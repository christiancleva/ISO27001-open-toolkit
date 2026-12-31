---
id: TECH-BRIDGE-02
title: Security & Availability Monitoring with Wazuh and Zabbix
version: 1.0.0
status: draft
owner: System Administrator / CSIRT Referent
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.7
  - A.5.25
  - A.5.28
  - A.5.33
  - A.8.6
  - A.8.7
  - A.8.15
  - A.8.16
  - A.8.17
  - A.7.11
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.b, Art. 24.2.c, Art. 24.2.g, Art. 25
  - ACN Det. 379907/2025 - Annex 1 (DE.CM-01, DE.CM-09, PR.PS-04)
  - ACN Det. 379907/2025 - Annex 3 (IS-1, IS-2, IS-3)
related_docs:
  - ../01-policies/pol-04-incident-management-csirt.md
  - ../02-procedures/proc-01-csirt-incident-workflow.md
  - ../05-nis2-italy-overlay/acn-significant-incidents-all3.md
  - ../05-nis2-italy-overlay/form-csirt-notification-draft.md
---

# Security & Availability Monitoring: Wazuh + Zabbix

> [!TIP]
> **Step-by-Step Operational Playbooks ([`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)):** [`SEC-SOC-01` Wazuh Manager](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/50-soc-monitoring/sec-soc-01-wazuh-manager.md) · [`SEC-SOC-02` Incident Response](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/50-soc-monitoring/sec-soc-02-incident-response-siem.md) · [`SEC-SOC-04` Zabbix & SLA](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/50-soc-monitoring/sec-soc-04-zabbix-monitoring-sla.md) · [`SEC-LNX-07` Linux Agent](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/10-linux-core/sec-lnx-07-logging-wazuh-agent.md) · [`SEC-WIN-05` Windows Agent & Sysmon](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/20-windows-core/sec-win-05-logging-wazuh-agent.md)

This guide defines an open-source, dual-layer monitoring architecture designed to satisfy **ISO/IEC 27001:2022** logging/monitoring controls and **ACN Determination 379907/2025** requirements for Important Entities:

* **Wazuh (SIEM / XDR / FIM):** Covers security event correlation, File Integrity Monitoring, malware/EDR telemetry, and centralized log retention (`PR.PS-04`, `DE.CM-01`, `DE.CM-09`).
* **Zabbix (Infrastructure & SLA Monitoring):** Covers real-time availability, capacity management, and Service Level (SL) tracking required to detect `IS-3` incidents (`DE.CM-01`, `A.8.6`).

---

## 1. Reference Architecture

```mermaid
flowchart LR
    subgraph Scope["Relevant Assets (reg-01-critical-assets.csv)"]
        A[Linux Servers<br/>Wazuh Agent + Zabbix Agent]
        B[Windows Server / AD<br/>Wazuh Agent + Sysmon + Zabbix]
        C[Firewall pfSense/OPNsense<br/>Syslog + SNMP]
        D[Proxmox VE / PBS<br/>Wazuh Agent + Zabbix]
    end

    subgraph Monitoring["Dedicated Management / SOC VLAN"]
        W[Wazuh Manager & Indexer<br/>SIEM / FIM / Log Archive]
        Z[Zabbix Server<br/>Availability / SLA / Capacity]
    end

    subgraph Response["Alerting & CSIRT Triage"]
        AL[Alert Channels<br/>Email / Telegram / Ticket]
        CS[CSIRT Referent<br/>Triage IS-1..IS-3 & 24h Timer]
    end

    A & B & D -->|TLS 1514/TCP| W
    C -->|Syslog 6514/TCP| W
    A & B & D -->|Agent 10051/TCP TLS/PSK| Z
    C -->|SNMPv3| Z
    W & Z --> AL --> CS
```

> **Firewall Rule Note:** Active checks (`10051/TCP` with TLS/PSK) are preferred because agents initiate the connection toward `VLAN 10`, avoiding inbound rules from the monitoring VLAN into production subnets. Use `10050/TCP` only if passive checks (`Zabbix Server → Agent`) are explicitly required. For network devices unable to support Syslog over TLS (`6514/TCP`), restrict plain `514/UDP-TCP` strictly to the dedicated Management VLAN (`VLAN 10`).

> **Network Isolation Note:** Deploy Wazuh and Zabbix on a dedicated **Management/SOC VLAN** with strict firewall rules (only ingestion ports open from monitored assets; UI/SSH restricted to Admin jump host/VPN).

---

## 2. Centralized Logging & Integrity (`PR.PS-04`, `A.8.15`, `A.5.33`)

To meet `PR.PS-04` and preserve forensic evidence (`A.5.28`), logs must be collected centrally, protected against tampering, and time-synchronized.

### 2.1 Minimum Log Sources to Collect
1. **Identity & Access:** Active Directory Security Logs (Event IDs `4624`, `4625`, `4672`, `4720`, `4728`, `4732`), Linux `auth.log` / `secure`, SSH, and `sudo` usage.
2. **Remote Access & Perimeter:** VPN authentication logs (WireGuard/OpenVPN/IPsec), firewall allow/deny logs (pfSense/OPNsense), and reverse proxy access logs.
3. **System & Privileged Activity:** Linux `auditd`, Windows PowerShell Script Block Logging (`4104`), and Sysmon telemetry.
4. **Backup & Virtualization:** Proxmox VE task logs and Proxmox Backup Server (PBS) job/verification logs.

### 2.2 Operational Baselines
* **Time Synchronization (`A.8.17`):** All monitored hosts, firewalls, and the Wazuh/Zabbix servers must sync against the same internal NTP source (e.g., `chrony` / AD PDC Emulator) so event timelines match during CSIRT investigations.
* **Retention & Protection (`A.5.33`):** Configure Wazuh Indexer ILM/ISM policies to retain hot/warm security logs for at least **6–12 months** (or longer per internal policy/legal requirements), with automated snapshots exported to immutable storage (e.g., PBS or read-only S3/NFS).
* **Log Tampering Alert:** Enable Wazuh internal alerts for agent disconnection (`rule_id: 504`) and log clearing events (Windows Event ID `1102` / `104`).

### 2.3 Italian Regulatory Note: System Administrator Logs (Garante Privacy - 27 Nov 2008)
For Italian organizations, the **Italian Data Protection Authority (Garante Privacy) Provision on System Administrators (*Provvedimento "Amministratori di Sistema"*, 27 November 2008)** mandates strict technical requirements for privileged access logging:
* **Scope:** Access logs (login/logout, `sudo`, RDP, SSH, Active Directory admin events, firewall/hypervisor/backup consoles) generated by formally appointed System Administrators.
* **Minimum Retention:** Logs must be retained for **at least 6 months** in a manner that guarantees **completeness, integrity, and unalterability** (e.g., Wazuh centralized archive with SHA-256 checksums / WORM storage or immutable backup copy on PBS/Veeam HLR).
* **Auditability:** Access log integrity and completeness must be verifiable during periodic internal audits and annual reviews (`A.8.15`, `PR.PS-04`).

---

## 3. Continuous Detection & Malware Protection (`DE.CM-01`, `DE.CM-09`)

### 3.1 Wazuh Key Modules to Enable
* **File Integrity Monitoring (FIM / Syscheck):** Monitor critical OS binaries, `/etc`, webroots, and sensitive SMB shares in `realtime="yes"` mode. Essential for detecting unauthorized modifications and ransomware encryption (`IS-2`).
* **Malware & EDR Telemetry (`DE.CM-09`, `A.8.7`):**
  * Forward Windows Defender / third-party AV/EDR alerts directly into Wazuh.
  * Enable Wazuh **Rootcheck** and **SCA (Security Configuration Assessment)** to detect rootkits and configuration drift against CIS Benchmarks.
* **Vulnerability Detection:** Enable Wazuh's native Vulnerability Detector to complement periodic OpenVAS scans (`ID.RA-01`).

### 3.2 Zabbix Service Level (SL) Monitoring (`DE.CM-01`, `A.8.6`)
ACN `DE.CM-01` requires defining **expected Service Levels (SL)** to objectively determine when a disruption becomes a significant incident (`IS-3`).

* **Criticality Mapping:** Tag every Zabbix host with its `asset_id` from `reg-01-critical-assets.csv` and a `NIS2_Scope: Yes` tag.
* **SLA / Services Tree:** Use Zabbix **Services** to define uptime targets (e.g., `99.5%` monthly) and downtime thresholds (e.g., continuous outage greater than 2 hours on ERP/File Server/Firewall) that automatically trigger a `Disaster` alert.
* **Capacity & Hardware Health:** Monitor CPU, RAM, disk saturation (alert at 85% Warning / 95% High), RAID status, and UPS battery state (`A.7.11`).

---

## 4. Mapping Alerts to ACN Annex 3 (`IS-1`, `IS-2`, `IS-3`)

Use this mapping to configure high-priority alert routing (e.g., dedicated Telegram/email channel for the CSIRT Referent) so that potential **24-hour CSIRT notifications** are never buried in routine noise.

| ACN Annex 3 Code | Incident Type | Wazuh Triggers (Examples) | Zabbix Triggers (Examples) |
| :--- | :--- | :--- | :--- |
| **IS-1** | **Loss of Confidentiality** | • Repeated authentication failures followed by success (`5720` / brute force).<br>• Unauthorized access to sensitive SMB shares or database dumps.<br>• Sysmon alerts for mass archiving tools (`7z`, `rar`, `tar`) on file servers. | • Sustained outbound bandwidth spike on WAN interface (e.g., greater than 80% baseline for 15+ min outside backup windows). |
| **IS-2** | **Loss of Integrity** | • High-frequency FIM modifications/deletions (`550`, `553`, `554` — ransomware pattern).<br>• Unauthorized changes to AD privileged groups (`Domain Admins`) or firewall configs.<br>• Malware/EDR quarantine failure alerts (`DE.CM-09`). | • Checksum mismatch on monitored critical configuration files.<br>• Database corruption or failed PBS backup verification jobs. |
| **IS-3** | **Loss of Availability** | • Sudden stop of critical Windows/Linux services or security daemons.<br>• High-volume web/auth error floods (application-layer DoS). | • `ICMP ping down` or `Service down` on `NIS2_Scope: Yes` hosts exceeding defined SL/RTO threshold.<br>• WAN link down or firewall state table exhaustion. |

---

## 5. Audit Evidence Checklist

During an ISO/IEC 27001:2022 audit or ACN inspection, export the following artifacts to prove operational effectiveness:

- [ ] **Agent Coverage Report:** List of active Wazuh and Zabbix agents cross-checked against `03-registers/reg-01-critical-assets.csv` (100% coverage of NIS2-relevant assets).
- [ ] **Log Retention Proof:** Screenshot/export of Wazuh Indexer retention policy (`ISM`) and oldest available index date (`PR.PS-04`).
- [ ] **SL & Availability Report:** Zabbix SLA/Services report for the last quarter showing uptime and threshold definitions (`DE.CM-01`).
- [ ] **Alerting & Triage Test:** Evidence of a periodic alert test (e.g., simulated FIM change or service stop) showing the alert reaching the CSIRT Referent within minutes (`RS.MA-01`).
- [ ] **Ready-to-Use Detection & Monitoring Artifacts (`v1.1.0`):** Deploy [`snippets/wazuh/local_rules_nis2_iso27001.xml`](snippets/wazuh/local_rules_nis2_iso27001.xml) (rules `100101–100109`, including Garante AdS, Windows AD events, agent disconnect, and `IS-2` FIM burst) alongside [`snippets/zabbix/template_nis2_linux_compliance.yaml`](snippets/zabbix/template_nis2_linux_compliance.yaml) and [`snippets/zabbix/template_nis2_windows_compliance.yaml`](snippets/zabbix/template_nis2_windows_compliance.yaml).
