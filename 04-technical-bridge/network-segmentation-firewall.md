---
id: TECH-BRIDGE-03
title: Network Segmentation, Firewall Hardening & Secure Remote Access (pfSense / OPNsense)
version: 1.0.0
status: draft
owner: System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.14
  - A.6.7
  - A.8.9
  - A.8.13
  - A.8.16
  - A.8.20
  - A.8.21
  - A.8.22
  - A.8.23
  - A.8.24
  - A.8.27
  - A.8.31
  - A.5.19
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.c, Art. 24.2.d, Art. 24.2.e, Art. 24.2.h, Art. 24.2.l
  - ACN Det. 379907/2025 - Annex 1 (PR.IR-01, PR.DS-02, PR.DS-11, PR.AA-03, DE.CM-01, PR.PS-04)
related_docs:
  - ../01-policies/pol-02-access-control-and-iam.md
  - ../01-policies/pol-05-vulnerability-and-patching.md
  - ../01-policies/pol-06-supply-chain-security.md
  - ../02-procedures/proc-03-supplier-security-onboarding.md
  - monitoring-wazuh-zabbix.md
  - immutable-backup-proxmox-pbs.md
---

# Network Segmentation, Firewall Hardening & Secure Remote Access

> [!TIP]
> **Step-by-Step Operational Playbooks ([`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)):** [`SEC-NET-01` Firewall 7-VLAN](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/40-network-connectivity/sec-net-01-firewall-pfsense-opnsense.md) · [`SEC-NET-02` VPN OpenVPN/WireGuard](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/40-network-connectivity/sec-net-02-vpn-wireguard-openvpn.md) · [`SEC-NET-03` L2 Switches](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/40-network-connectivity/sec-net-03-network-switches-layer2.md) · [`SEC-NET-04` Wi-Fi & Guest](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/40-network-connectivity/sec-net-04-wifi-enterprise-guest.md) · [`SEC-HYP-02` Proxmox SDN](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/00-hypervisors/sec-hyp-02-proxmox-ve-networking-sdn.md) · [`SEC-SVC-07` Nginx TLS](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-07-nginx-reverse-proxy-tls.md) · [`SEC-CLD-02` Email SPF/DKIM/DMARC](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/60-cloud-saas/sec-cld-02-email-security-spf-dkim-dmarc.md)

This guide provides an open-source network security baseline using **pfSense** or **OPNsense** to satisfy **ISO/IEC 27001:2022** network controls (`A.8.20`–`A.8.22`, `A.6.7`) and **ACN Determination 379907/2025** requirements (`PR.IR-01`, `PR.DS-02`, `PR.AA-03`, `DE.CM-01`).

The primary goal is **blast-radius reduction**: preventing lateral movement from compromised endpoints or third-party VPNs into core servers, management interfaces, and immutable backups.

---

## 1. Reference VLAN Segmentation Schema (`A.8.22`, `PR.IR-01`)

A flat corporate LAN is the primary enabler of ransomware propagation. Segment traffic into dedicated VLANs terminated at the firewall so that **all inter-VLAN traffic is inspected and logged**.

```mermaid
flowchart TB
    WAN[Internet / WAN] <--> FW[Firewall: pfSense / OPNsense<br/>Default-Deny Inter-VLAN + Suricata + Syslog to Wazuh]
    VPN[Remote Access VPN<br/>OpenVPN + MFA / WireGuard] <--> FW

    FW --- V10[VLAN 10: MGMT / SOC<br/>10.10.10.0/24<br/>Hypervisors, Switches, Wazuh, Zabbix]
    FW --- V20[VLAN 20: CORE SERVERS<br/>10.10.20.0/24<br/>AD/DC, ERP, DB, File Server]
    FW --- V30[VLAN 30: BACKUP<br/>10.10.30.0/24<br/>Proxmox Backup Server / Veeam HLR]
    FW --- V40[VLAN 40: WORKSTATIONS<br/>10.10.40.0/24<br/>Corporate PCs & Laptops]
    FW --- V50[VLAN 50: DMZ<br/>10.10.50.0/24<br/>Reverse Proxy / Public Services]
    FW --- V60[VLAN 60: GUEST / BYOD<br/>10.10.60.0/24<br/>Internet Only - Client Isolation]
    FW --- V70[VLAN 70: OT / ISOLATED<br/>10.10.70.0/24<br/>No Internet - Strict Whitelist]
```

### VLAN Matrix & Trust Levels

| VLAN ID | Name | Example Subnet | Trust Level | Key Assets | Permitted Traffic Summary |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **10** | `MGMT-SOC` | `10.10.10.0/24` | **Critical** | Proxmox VE, IPMI/iLO, Switch Mgmt, Wazuh, Zabbix, OpenVAS | Accessible **only** from Admin Jump Host / Admin VPN. Receives logs/agents from other VLANs. |
| **20** | `SERVERS` | `10.10.20.0/24` | **High** | Active Directory, File Server, ERP, Databases | Accepts only required app ports (e.g., SMB, HTTPS, SQL, LDAP/Kerberos) from `VLAN 40`. |
| **30** | `BACKUP` | `10.10.30.0/24` | **Critical** | Proxmox Backup Server (PBS) / Veeam HLR | Strictly limited backup ports (`8007/TCP` for PBS) from hypervisors/servers. Blocked from `VLAN 40` and user VPNs. |
| **40** | `USERS` | `10.10.40.0/24` | **Medium** | Employee Windows/Linux Workstations | Internet via filtered DNS/HTTPS; specific app ports to `VLAN 20`. **Blocked** from `VLAN 10`, `30`, `70`. |
| **50** | `DMZ` | `10.10.50.0/24` | **Low** | Reverse Proxy (Nginx/HAProxy), Web Apps | Inbound `443/TCP` from WAN. Strictly whitelisted backend ports to `VLAN 20`. No outbound initiate to `VLAN 10/30`. |
| **60** | `GUEST` | `10.10.60.0/24` | **Untrusted** | Guest Wi-Fi, Personal Phones | Outbound `80/443/TCP` to WAN only. **Total RFC 1918 block** (cannot reach any internal VLAN). |
| **70** | `OT-LAB` | `10.10.70.0/24` | **Isolated** | Test/Dev (`A.8.31`) or Industrial/OT Systems | Zero Internet access. No inbound from `VLAN 40`. Only explicit services if required (e.g., internal NTP `123/UDP`). |

---

## 2. Firewall Rule Design & Egress Filtering (`A.8.20`, `A.8.21`, `A.8.23`)

1. **Default-Deny Everywhere:** Rely on the implicit deny rule at the bottom of every VLAN interface. Never deploy `Allow Any to Any` rules on internal corporate VLANs.
2. **Explicit RFC 1918 Block Alias:** Create a firewall alias `RFC1918_PRIVATE` (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) and place a `Block` rule toward `RFC1918_PRIVATE` above the Internet-allow rule on `VLAN 60 (GUEST)` and `VLAN 50 (DMZ)`.
3. **Egress Filtering (Outbound Control):** Restrict outbound traffic from `VLAN 20 (SERVERS)` and `VLAN 10 (MGMT)` to prevent C2 callbacks and unauthorized data exfiltration (`IS-1`). Allow only internal DNS, internal NTP, and HTTPS (`443/TCP`) to verified OS/package repositories.
4. **DNS Enforcement (`A.8.23`):** Force all clients to use internal DNS resolvers (Unbound with DNSBL / AD DNS) and block direct outbound `53/UDP`, `53/TCP`, and known DoH (DNS-over-HTTPS) IPs from `VLAN 40`.

---

## 3. Advanced pfSense / OPNsense Hardening (`A.8.9`, `A.8.13`, `A.8.16`, `PR.PS-04`)

### 3.1 WebGUI, SSH & Console Hardening
* **Interface Binding:** Bind the WebGUI and SSH daemon **exclusively to `VLAN 10 (MGMT)`** (never `All` interfaces, never `WAN`).
* **WebGUI TLS & Session Controls:**
  * Enforce **HTTPS only** (`TLS 1.2+ / 1.3`) using a certificate issued by your internal CA (avoiding untrusted self-signed browser warnings).
  * Set WebGUI session timeout to **15 minutes** and disable HTTP-to-HTTPS redirect on non-management interfaces.
  * Disable the default **Anti-Lockout Rule** *only after* verifying an explicit allow rule from the Admin Jump Host IP in `VLAN 10` to the firewall management port.
* **SSH & Physical Console:**
  * Keep SSH **disabled by default**; if required for automation/Ansible, enforce **Public Key Authentication only** (`Ed25519`, password login disabled) restricted to `VLAN 10`.
  * Enable **Password Protect the Console Menu** so physical/IPMI console access requires admin credentials (`PR.AA-06`).
* **Dedicated Admin Accounts (`PR.AA-01`):** Create named administrator accounts with **TOTP MFA** enabled (native in OPNsense; via RADIUS/local TOTP in pfSense) and disable or lock the default `admin`/`root` account for daily use.

### 3.2 IDS/IPS (Suricata) & Threat Intelligence (`DE.CM-01`, `A.8.16`)
* **Phased Deployment:** Enable **Suricata** on `WAN`, `VLAN 50 (DMZ)`, and `VLAN 20 (SERVERS)` in **IDS (Alert-only) mode** for 2–4 weeks to tune false positives before switching critical rulesets to **IPS (Inline Drop) mode**.
* **Recommended Rulesets:** Enable **ET Open (Emerging Threats)**, **Abuse.ch Feodo Tracker / SSLBL**, and **OPNsense/pfSense telemetry rules** focused on C2 traffic, exploit kits, and malware callbacks.
* **IP Blocklists & CrowdSec:**
  * **OPNsense:** Deploy **CrowdSec** (with firewall bouncer) + URL Table Aliases for GeoIP and malicious IP feeds.
  * **pfSense:** Deploy **pfBlockerNG-devel** for GeoIP filtering (blocking inbound traffic from non-business countries) and automated IP/DNSBL threat feeds.
* **Centralized SIEM Forwarding (`PR.PS-04`):** Forward firewall filter logs, VPN auth logs, system audit logs, and Suricata alerts (`eve.json` / Syslog) directly to **Wazuh** (`monitoring-wazuh-zabbix.md`) to correlate `IS-1` and `IS-3` events.

### 3.3 Automated Encrypted `config.xml` Backup (`A.8.13`, `PR.DS-11`)
The firewall configuration (`config.xml`) contains VLAN definitions, VPN keys, and NAT rules—losing it extends recovery time (`RTO`) dramatically during a hardware failure.

* **OPNsense:** Configure built-in automated encrypted backups to **Nextcloud**, **Google Drive**, or a private **Git repository** (in `VLAN 10`/`VLAN 30`) with **AES-256 encryption** enabled.
* **pfSense:** Enable **AutoConfigBackup (ACB)** with a strong encryption password, or schedule an automated encrypted pull via SSH/API from a hardened backup host in `VLAN 30`.
* **Offline Copy:** Archive a fresh encrypted `config.xml` copy after every major firewall change into your offline/immutable backup repository (`immutable-backup-proxmox-pbs.md`).

---

## 4. Secure Remote Access: OpenVPN & WireGuard with MFA (`A.6.7`, `PR.IR-01`, `PR.AA-03`)

ACN `PR.IR-01` requires documented governance of remote access, while `PR.AA-03` mandates **MFA** on remote and privileged connections. Never expose RDP (`3389/TCP`) or SMB (`445/TCP`) directly on WAN.

### 4.1 Protocol Selection & MFA Architecture

| Protocol | Cryptographic Baseline | Native MFA Support | Best Use Case |
| :--- | :--- | :--- | :--- |
| **OpenVPN** | TLS 1.3, `AES-256-GCM` / `ChaCha20-Poly1305`, `tls-crypt` enabled, per-user X.509 certificate | **Native:** Integrates directly with **Local TOTP** (OPNsense), **FreeRADIUS**, or **PrivacyIDEA** (`password + 6-digit OTP`) | **Primary choice for employee & supplier remote access** where strict per-session MFA is mandatory (`PR.AA-03`). |
| **WireGuard** | `ChaCha20-Poly1305`, `Curve25519`, `BLAKE2s`, Pre-Shared Key (PSK) per peer | **Not native** (stateless protocol). Requires pairing with an MFA-enforced **Jump Host / Bastion** (e.g., Apache Guacamole + TOTP) or an IdP-backed wrapper (e.g., NetBird / Firezone / Tailscale). | **Site-to-Site tunnels** (e.g., Off-Site PBS Pull-Sync) and **Admin VPN** when paired with MFA on the target management/bastion layer. |

### 4.2 Split-Tunneling vs. Full-Tunneling
* **Full-Tunnel (`Redirect Gateway`):** Route all client traffic through the corporate firewall when users connect from untrusted networks (hotels, public Wi-Fi) or when strict egress filtering/DNSBL inspection is required.
* **Split-Tunnel:** Route only corporate subnets (`VLAN 20`, etc.) through the VPN to preserve WAN bandwidth—acceptable **only** if corporate laptops run local EDR/antimalware (`DE.CM-09`) and hardened OS firewalls (`hardening-linux-and-ad.md`).

### 4.3 Third-Party & Supplier Access (`GV.SC-02`, `A.5.19`)
* **Disabled by Default:** Supplier VPN accounts must remain **disabled** and be enabled strictly for the duration of an approved maintenance window (`proc-03-supplier-security-onboarding.md`).
* **Dedicated Supplier Subnet:** Assign vendor VPN sessions to a dedicated subnet (`10.10.98.0/24`) with firewall rules permitting access **only** to the single target server and port they maintain.
* **Bastion / Jump Host (Recommended):** Route vendor access through an internal web bastion (e.g., **Apache Guacamole** with TOTP MFA and session recording) rather than granting direct L3 routing into `VLAN 20`.
* **Rapid Revocation:**
  * **OpenVPN:** Revoke compromised or terminated user certificates immediately via the firewall's **Certificate Revocation List (CRL)** linked to the OpenVPN server instance.
  * **WireGuard:** Delete the peer's public key from the WireGuard instance and restart/reload the interface immediately.

---

## 5. Data-in-Transit Protection (`PR.DS-02`, `A.5.14`, `A.8.24`)

* **Modern TLS Only:** Enforce **TLS 1.2+** (preferring **TLS 1.3**) on all exposed reverse proxies (HAProxy/Nginx), VPN portals, and internal management UIs. Disable SSLv3, TLS 1.0, and TLS 1.1.
* **Eliminate Cleartext Protocols:** Block or disable `Telnet (23)`, `FTP (21)`, `HTTP (80)` for admin panels, `SNMPv1/v2c` (use **SNMPv3** with `authPriv` for Zabbix), and `SMBv1`.
* **Certificate Lifecycle:** Automate public TLS certificates via the **ACME / Let's Encrypt** plugin on pfSense/OPNsense and monitor certificate expiration in **Zabbix** to prevent `IS-3` service disruptions.

---

## 6. Audit Evidence Checklist

Export and archive the following artifacts for ISO/IEC 27001:2022 audits and ACN inspections:

- [ ] **Network & VLAN Diagram:** Updated logical topology matching active firewall interfaces (`A.8.22`, `PR.IR-01`).
- [ ] **Firewall Ruleset & Hardening Export:** Sanitized ruleset export proving default-deny inter-VLAN rules, WebGUI bound only to `VLAN 10`, and WAN management disabled (`A.8.20`, `A.8.9`).
- [ ] **Suricata & Syslog Proof:** Screenshot/export of active Suricata rulesets and live firewall/VPN log ingestion in Wazuh (`DE.CM-01`, `PR.PS-04`).
- [ ] **Encrypted `config.xml` Backup Proof:** Verification of automated encrypted firewall configuration backups and last successful restore test (`A.8.13`, `PR.DS-11`).
- [ ] **VPN User, MFA & CRL Audit:** List of active employee and supplier VPN accounts cross-checked against HR/active contracts, proving MFA enforcement and up-to-date CRL (`PR.AA-03`, `GV.SC-02`).
- [ ] **External Exposure Scan:** Latest unauthenticated **OpenVAS** WAN scan report confirming zero unauthorized open ports (`ID.RA-01`).
