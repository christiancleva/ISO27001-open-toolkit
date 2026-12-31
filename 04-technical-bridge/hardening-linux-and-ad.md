---
id: TECH-BRIDGE-01
title: Linux, SSH & Active Directory Hardening Baseline (IAM, MFA & Configuration)
version: 1.0.0
status: draft
owner: System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.15
  - A.5.16
  - A.5.17
  - A.5.18
  - A.7.9
  - A.8.1
  - A.8.2
  - A.8.5
  - A.8.8
  - A.8.9
  - A.8.17
  - A.8.24
  - A.7.7
  - A.7.10
  - A.8.19
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.e, Art. 24.2.g, Art. 24.2.h, Art. 24.2.i, Art. 24.2.l
  - ACN Det. 379907/2025 - Annex 1 (PR.AA-01, PR.AA-03, PR.AA-05, PR.DS-01, PR.PS-02)
related_docs:
  - ../01-policies/pol-02-access-control-and-iam.md
  - ../01-policies/pol-05-vulnerability-and-patching.md
  - monitoring-wazuh-zabbix.md
  - network-segmentation-firewall.md
  - ../02-procedures/proc-04-user-lifecycle-and-access-review.md
---

# Linux, SSH & Active Directory Hardening Baseline

> [!TIP]
> **Step-by-Step Operational Playbooks ([`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)):** [`SEC-LNX-01`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/10-linux-core/sec-lnx-01-partitioning-filesystems.md) · [`SEC-LNX-02`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/10-linux-core/sec-lnx-02-luks-encryption.md) · [`SEC-LNX-04`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/10-linux-core/sec-lnx-04-ssh-hardening.md) · [`SEC-WIN-02`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/20-windows-core/sec-win-02-bitlocker-policies.md) · [`SEC-WIN-06`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/20-windows-core/sec-win-06-endpoints-workstations-edr.md) · [`SEC-SVC-01`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-01-active-directory-ds.md) · [`SEC-SVC-02`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-02-samba-ad-dc.md) · [`SEC-SVC-09`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-09-bastion-vaultwarden.md) · [`SEC-CLD-01`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/60-cloud-saas/sec-cld-01-microsoft-365-entra-id.md)

This guide defines an actionable, open-source-friendly hardening baseline for **Linux servers**, **Active Directory (Windows Server / Samba AD DC)**, and **corporate endpoints**. It translates **ISO/IEC 27001:2022** (`A.8.2`, `A.8.5`, `A.8.9`) and **ACN Determination 379907/2025** (`PR.AA-01`, `PR.AA-03`, `PR.AA-05`, `PR.DS-01`, `PR.PS-02`) into verifiable system configurations.

---

## 1. Identity Lifecycle & Privileged Account Separation (`A.8.2`, `PR.AA-01`, `PR.AA-05`)

Compromised credentials with administrative rights are the primary pivot point for ransomware and lateral movement.

### Mandatory Separation Rules
* **Zero Shared Accounts:** Every human operator must have a personal, named account (`j.doe`). Shared `admin` or `root` logins over the network are forbidden (`PR.AA-01`).
* **Dedicated Privileged Accounts (2-Account Model):**
  * **Standard Account (`j.doe`):** Used for daily work (email, web browsing, office apps). **Zero** local admin or Domain Admin rights.
  * **Admin Account (`adm.j.doe`):** Used exclusively for server administration, GPO edits, and firewall management. **No** email inbox, **no** web browsing, and blocked from interactive logon on standard user workstations.
* **Service Accounts:** Use Group Managed Service Accounts (**gMSA**) on Windows AD or dedicated, non-interactive system users (`/usr/sbin/nologin`) on Linux with least-privilege permissions.
* **Quarterly Access Review (`A.5.18`):** Export Active Directory privileged groups (`Domain Admins`, `Enterprise Admins`, `Administrators`) and Linux `/etc/sudoers` every quarter to revoke stale permissions immediately.

---

## 2. Multi-Factor Authentication (MFA) Enforcement (`A.8.5`, `PR.AA-03`)

ACN `PR.AA-03` mandates **MFA** on remote access, privileged accounts, and relevant systems.

| Access Layer | Recommended Open-Source / Standard Implementation | Enforcement Scope |
| :--- | :--- | :--- |
| **VPN & Remote Access** | WireGuard / OpenVPN + TOTP/RADIUS (e.g., FreeRADIUS, PrivacyIDEA, or Keycloak/Authentik OIDC) | **100%** of remote users and suppliers |
| **Linux SSH (Privileged)** | SSH Public Key (`Ed25519`) **+** `libpam-google-authenticator` (TOTP) or FIDO2/WebAuthn (`sk-ssh-ed25519`) | All Linux servers in `VLAN 10` and `VLAN 20` |
| **Web Admin Panels** | Built-in TOTP/WebAuthn (Proxmox VE, PBS, OPNsense, Wazuh, Zabbix) or SSO via Authentik/Keycloak | **100%** of administrative interfaces |
| **Windows / AD Admin** | Windows Hello for Business, FIDO2 keys, or PrivacyIDEA / Duo / Entra ID MFA for RDP & privileged logons | Domain Controllers, Admin Jump Host, Tier-0 servers |
| **Cloud / Email / M365** | Native Conditional Access / TOTP / FIDO2 (disable SMS fallback where possible) | **100%** of corporate accounts |

---

## 3. Linux & SSH Hardening Baseline (`A.8.9`, `PR.PS-02`, `PR.DS-01`)

Apply this baseline to all Debian/Ubuntu/RHEL-family servers (ideally automated via **Ansible** and verified via **Wazuh SCA**).

### 3.1 SSH Daemon Hardening (`/etc/ssh/sshd_config.d/99-hardening.conf`)
```ini
# /etc/ssh/sshd_config.d/99-hardening.conf
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes

# Required on Debian/Ubuntu (OpenSSH 8.7+) when using MFA (publickey + TOTP/PAM)
KbdInteractiveAuthentication yes
UsePAM yes
AuthenticationMethods publickey,keyboard-interactive

MaxAuthTries 3
LoginGraceTime 30
X11Forwarding no
AllowAgentForwarding no
AllowGroups ssh-admins
```

> **Lockout Warning:** Never close your active SSH session after applying this configuration. First run `sudo sshd -t && sudo systemctl reload ssh`, then open a **second** terminal window to verify that both your SSH key and PAM/TOTP MFA prompt work as expected. (`Protocol 2` is omitted as it has been deprecated since OpenSSH 7.4+.)

### 3.2 OS, Patching & Data-at-Rest (`PR.PS-02`, `PR.DS-01`)
* **Supported OS Only (`PR.PS-02`):** Decommission or isolate any End-of-Life (EOL) distribution. Enable `unattended-upgrades` (Debian/Ubuntu) or `dnf-automatic` (RHEL/Rocky) for security patches on non-critical nodes, and scheduled patching windows (within 72h for Critical CVEs) on core servers.
* **Host Firewall & Brute-Force Protection:** Enable `ufw` or `nftables` (default-deny inbound, allow SSH only from `VLAN 10 MGMT`). Deploy `fail2ban` or `CrowdSec` on exposed nodes.
* **Disk Encryption (`PR.DS-01`):** Use **LUKS2** full-disk encryption on physical servers storing sensitive data and on **100%** of Linux laptops.
* **Time Synchronization (`A.8.17`):** Configure `chrony` pointing to the internal NTP server so `auditd` and Wazuh logs remain synchronized.
* **Audit Logging (`PR.PS-04`):** Enable `auditd` rules monitoring `/etc/passwd`, `/etc/shadow`, `/etc/sudoers`, and `/etc/ssh/sshd_config`, forwarded to Wazuh.

---

## 4. Active Directory & Windows Endpoint Hardening (`A.8.1`, `A.8.9`, `PR.AA-05`)

Apply via dedicated **Group Policy Objects (GPOs)** linked to specific Organizational Units (OUs): `OU=Domain Controllers`, `OU=Servers`, and `OU=Workstations`.

### 4.1 Core GPO Security Baseline
1. **Password & Lockout Policy (`A.5.17`):**
   * Minimum length: **14 characters** (or 16+ for privileged accounts via Fine-Grained Password Policies).
   * Account lockout threshold: **5 invalid attempts**, lockout duration **15–30 minutes**.
   * Enforce a corporate password manager (e.g., self-hosted **Bitwarden / Vaultwarden**).
2. **Eliminate Legacy Protocols (`A.8.24`):**
   * Disable **SMBv1** across all servers and workstations.
   * Enforce **SMB Signing** (`Microsoft network server/client: Digitally sign communications (always)`).
   * Disable **LLMNR** and **NetBIOS over TCP/IP** to prevent credential relay attacks (Responder).
   * Restrict **NTLMv1**; set LAN Manager authentication level to `Send NTLMv2 response only. Refuse LM & NTLM`.
3. **Endpoint & Local Admin Hardening (`A.8.1`, `A.7.10`, `A.8.19`):**
   * Deploy **Windows LAPS** (Local Administrator Password Solution) so every workstation has a unique, rotated local admin password.
   * Block standard users from installing software (`A.8.19`) and restrict **USB mass storage** via GPO (`A.7.10`) except for authorized exceptions.
   * Enforce automatic screen lock after **5–10 minutes** of inactivity (`A.7.7`).
   * Enable **BitLocker** full-disk encryption on **100%** of corporate laptops (`A.7.9`, `PR.DS-01`) with recovery keys backed up in Active Directory.
4. **PowerShell & Audit Telemetry (`PR.PS-04`):**
   * Enable **PowerShell Script Block Logging** (`Event ID 4104`) and **Module Logging**.
   * Enable Advanced Audit Policy Configuration for Account Logon, Account Management, and Privilege Use (ingested by Wazuh).

---

## 5. Audit Evidence Checklist

Collect and archive the following artifacts to prove compliance during ISO/IEC 27001:2022 audits and ACN inspections:

- [ ] **Privileged Access Export (`PR.AA-01`, `A.8.2`):** Quarterly export of AD `Domain Admins` / `Administrators` and Linux `sudoers` confirming zero shared accounts and strict separation of admin vs. standard users.
- [ ] **MFA Enforcement Proof (`PR.AA-03`, `A.8.5`):** Screenshots/exports of VPN, SSH, and admin panel MFA configurations.
- [ ] **Hardening & Drift Report (`A.8.9`):** **Wazuh SCA (CIS Benchmark)** compliance score export for Linux and Windows servers.
- [ ] **GPO & Encryption Report (`PR.DS-01`, `A.7.9`):** Exported HTML report (`Get-GPOReport -All -ReportType Html`) and BitLocker/LUKS encryption status inventory for all laptops.
- [ ] **Patching & Vulnerability Proof (`PR.PS-02`, `ID.RA-01`):** Latest OpenVAS scan report and OS patch level summary showing zero EOL systems in production.
- [ ] **Automated Read-Only Audit Evidence (`v1.1.0`):** Run [`snippets/ansible/verify_linux_baseline.yml`](snippets/ansible/verify_linux_baseline.yml) (Linux SSH/MFA/agents/firewall/NTP) and [`snippets/windows/audit_ad_baseline.ps1`](snippets/windows/audit_ad_baseline.ps1) (AD privileged groups, inactive accounts, password policies & PSOs) to generate CSV audit snapshots.
