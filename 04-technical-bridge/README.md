# 04-technical-bridge | Open-Source Technical Implementation Guides

This folder bridges the gap between **compliance documentation** (`01-policies/`, `02-procedures/`) and **real-world sysadmin implementation**. All guides are written in English for broader open-source usability and map directly to **ISO/IEC 27001:2022 Annex A** and **ACN Determination 379907/2025 (Annex 1 & Annex 3)**.

## Available Technical Guides

| ID                 | File                                                                         | Core Stack                                                             | Primary Compliance Mapping                                                           |
| :----------------- | :--------------------------------------------------------------------------- | :--------------------------------------------------------------------- | :----------------------------------------------------------------------------------- |
| **TECH-BRIDGE-01** | [`hardening-linux-and-ad.md`](hardening-linux-and-ad.md)                     | Linux, SSH, Active Directory GPO, LAPS, BitLocker/LUKS, MFA            | `A.8.1`, `A.8.2`, `A.8.5`, `A.8.9` / `PR.AA-01/03/05`, `PR.DS-01`, `PR.PS-02`        |
| **TECH-BRIDGE-02** | [`monitoring-wazuh-zabbix.md`](monitoring-wazuh-zabbix.md)                   | Wazuh (SIEM/XDR/FIM), Zabbix (Availability/SLA), NTP                   | `A.8.6`, `A.8.7`, `A.8.15–A.8.17` / `DE.CM-01`, `DE.CM-09`, `PR.PS-04`, `IS-1..IS-3` |
| **TECH-BRIDGE-03** | [`network-segmentation-firewall.md`](network-segmentation-firewall.md)       | pfSense / OPNsense, VLANs, Suricata IDS/IPS, OpenVPN + MFA / WireGuard | `A.6.7`, `A.8.20–A.8.24`, `A.8.31` / `PR.IR-01`, `PR.DS-02`, `PR.AA-03`              |
| **TECH-BRIDGE-04** | [`immutable-backup-proxmox-pbs.md`](immutable-backup-proxmox-pbs.md)         | Proxmox VE + Proxmox Backup Server (Append-Only, Pull-Sync, 3-2-1-1-0) | `A.5.30`, `A.8.13`, `A.8.14` / `PR.DS-11`, `RC.RP-01`, `ID.IM-04`                    |
| **TECH-BRIDGE-05** | [`immutable-backup-veeam-m365.md`](immutable-backup-veeam-m365.md)           | Veeam B&R CE + Hardened Linux Repository (XFS) + Veeam M365 CE         | `A.5.23`, `A.5.30`, `A.8.13` / `PR.DS-11`, `RC.RP-01`, `ID.AM-04`                    |
| **TECH-BRIDGE-06** | [`vulnerability-management-openvas.md`](vulnerability-management-openvas.md) | Greenbone / OpenVAS (Auth & Unauth Scans), CSIRT Italia / CISA KEV SLA | `A.5.6`, `A.8.8`, `A.8.34` / `ID.RA-01`, `ID.RA-08`, `PR.PS-02`                      |

> **Alternative / Complementary Backups:** `TECH-BRIDGE-04` (Proxmox PBS) and `TECH-BRIDGE-05` (Veeam CE + M365) can be used independently or combined in hybrid SME environments (e.g., PBS for Linux/VMs + Veeam CE for Windows/SQL and Microsoft 365). Every guide ends with an **Audit Evidence Checklist** ready for ISO 27001 and ACN inspections.

---

## Ready-to-Use Technical Snippets (`snippets/` MIT License)

Starting with **v1.1.0**, the [`snippets/`](snippets/README.md) subdirectory provides executable **Compliance-as-Code** artifacts designed to deploy and verify the controls documented above:

| Artifact | Stack | Purpose | Compliance Mapping |
| :--- | :--- | :--- | :--- |
| [`local_rules_nis2_iso27001.xml`](snippets/wazuh/local_rules_nis2_iso27001.xml) | Wazuh SIEM | 9 custom rules (`100101–100109`): SSH/`sudo` audit (*Garante Privacy AdS 27/11/2008*), `root` login alerts, SSH/sudoers FIM (`550/553/554`), Windows AD events (`4728/4732/1102/4720`), agent disconnect, and ransomware FIM burst (`IS-2`). | `A.5.16`, `A.5.18`, `A.8.2`, `A.8.7`, `A.8.9`, `A.8.15`, `A.8.16` / `PR.AA-01`, `PR.AA-05`, `PR.PS-04`, `DE.CM-01` |
| [`template_nis2_linux_compliance.yaml`](snippets/zabbix/template_nis2_linux_compliance.yaml) | Zabbix 6.4 / 7.0+ | Active-check (`10051/TCP`) Linux template monitoring `wazuh-agent.service` (`systemd.unit.info`), NTP drift (`> 5s`), heartbeat (`IS-3`), and `/` capacity (`85%/95%`). | `A.8.6`, `A.8.16`, `A.8.17` / `DE.CM-01`, `PR.PS-04` |
| [`template_nis2_windows_compliance.yaml`](snippets/zabbix/template_nis2_windows_compliance.yaml) | Zabbix 6.4 / 7.0+ | Active-check (`10051/TCP`) Windows Server/AD template monitoring `WazuhSvc`, Antimalware/EDR (`WinDefend`), NTP drift, heartbeat (`IS-3`), and `C:` capacity (`85%/95%`). | `A.8.6`, `A.8.7`, `A.8.16`, `A.8.17` / `DE.CM-01`, `DE.CM-09`, `PR.PS-04` |
| [`verify_linux_baseline.yml`](snippets/ansible/verify_linux_baseline.yml) | Ansible | Read-only audit playbook (`--check` safe) verifying OpenSSH core hardening & MFA (`sshd -T`), Wazuh/Zabbix agents, host firewall, NTP sync, and optional CSV report export. | `A.8.2`, `A.8.5`, `A.8.9`, `A.8.16`, `A.8.17`, `A.8.20` / `PR.AA-01`, `PR.AA-03`, `PR.PS-04`, `PR.IR-01`, `DE.CM-01` |
| [`audit_ad_baseline.ps1`](snippets/windows/audit_ad_baseline.ps1) | PowerShell (AD) | Read-only audit script extracting privileged group members, inactive enabled accounts (`> 90d`), weak password flags, Default Domain Policy, and Fine-Grained PSOs. | `A.5.17`, `A.5.18`, `A.8.2`, `A.8.5` / `PR.AA-01`, `PR.AA-05` |
| [`verify_pbs_immutability.sh`](snippets/backup/verify_pbs_immutability.sh) | Bash (Proxmox PBS) | Read-only audit script verifying PBS datastores, capacity, append-only token ACLs (`DatastoreBackup`), Verify/Sync/Prune jobs, and recent task status. | `A.5.30`, `A.8.6`, `A.8.13` / `PR.DS-11`, `RC.RP-01` |

See [`snippets/README.md`](snippets/README.md) for deployment steps, `wazuh-logtest` validation, and read-only audit execution commands.

---

## Companion Operational Playbooks (`sysadmin-hardening-playbooks`)

While this folder provides concise, audit-oriented technical bridges and **read-only verification snippets**, step-by-step system hardening commands, service-specific configurations, and rollback procedures live in the companion repository **[`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)** (37 playbooks across 8 domains — see its [`compliance-matrix.csv`](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/compliance-matrix.csv)):

| Technical Bridge | Operational Hardening Playbooks (`sysadmin-hardening-playbooks`) |
| :--- | :--- |
| **TECH-BRIDGE-01** | `SEC-HYP-01`, `SEC-LNX-01..05`, `SEC-STG-02`, `SEC-WIN-01..03`, `SEC-WIN-06`, `SEC-SVC-01..06`, `SEC-SVC-08..09`, `SEC-CLD-01` |
| **TECH-BRIDGE-02** | `SEC-LNX-07`, `SEC-WIN-05`, `SEC-WIN-06`, `SEC-SOC-01`, `SEC-SOC-02`, `SEC-SOC-04` |
| **TECH-BRIDGE-03** | `SEC-HYP-02`, `SEC-LNX-05`, `SEC-STG-01`, `SEC-SVC-07`, `SEC-SVC-09`, `SEC-NET-01..04`, `SEC-CLD-02` |
| **TECH-BRIDGE-04** | `SEC-HYP-01`, `SEC-HYP-03`, `SEC-LNX-06`, `SEC-STG-01` |
| **TECH-BRIDGE-05** | `SEC-STG-01`, `SEC-WIN-04`, `SEC-SVC-03`, `SEC-SVC-08`, `SEC-CLD-01`, `SEC-CLD-02` |
| **TECH-BRIDGE-06** | `SEC-LNX-03`, `SEC-WIN-03`, `SEC-SVC-06`, `SEC-SOC-03` |
