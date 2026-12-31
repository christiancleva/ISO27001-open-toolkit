---
id: TECH-BRIDGE-05
title: Immutable Backups for Servers & Microsoft 365 (Veeam Community Edition)
version: 1.0.0
status: draft
owner: System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.23
  - A.5.29
  - A.5.30
  - A.8.13
  - A.8.14
  - A.8.24
  - A.8.17
  - A.8.22
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.c, Art. 24.2.d, Art. 24.2.h
  - ACN Det. 379907/2025 - Annex 1 (PR.DS-11, RC.RP-01, ID.IM-04, ID.AM-04, PR.DS-01)
related_docs:
  - ../01-policies/pol-03-backup-and-business-continuity.md
  - ../02-procedures/proc-02-backup-restore-testing.md
  - ../03-registers/reg-01-critical-assets.csv
  - immutable-backup-proxmox-pbs.md
  - network-segmentation-firewall.md
  - monitoring-wazuh-zabbix.md
---

# Immutable Backups for Servers & Microsoft 365 (Veeam Community Edition)

> [!TIP]
> **Step-by-Step Operational Playbooks ([`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)):** [`SEC-WIN-04` Veeam VBR & Hardened Repository](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/20-windows-core/sec-win-04-backup-veeam-vbr.md) · [`SEC-CLD-01` Microsoft 365 & Entra ID](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/60-cloud-saas/sec-cld-01-microsoft-365-entra-id.md) · [`SEC-STG-01` NAS/SAN & WORM](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/15-storage-nas/sec-stg-01-nas-san-security.md) · [`SEC-SVC-03` SQL Server](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-03-sql-server-windows.md) · [`SEC-SVC-08` TeamSystem ERP](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/30-services-applications/sec-svc-08-teamsystem-erp.md)

This guide provides a practical, zero-licensing-cost backup architecture for SMEs running hybrid **Windows/VMware/Hyper-V/Proxmox** servers and **Microsoft 365**, using **Veeam Backup & Replication (VBR) Community Edition** and **Veeam Backup for Microsoft 365 (VB365) Community Edition**.

It serves as an alternative or complement to `immutable-backup-proxmox-pbs.md`, directly addressing **ISO/IEC 27001:2022** (`A.8.13`, `A.5.23`, `A.5.30`) and **ACN Determination 379907/2025** (`PR.DS-11`, `RC.RP-01`).

---

## 1. Community Edition Scope & Licensing Limits

Before adopting this architecture, verify that your relevant assets (`reg-01-critical-assets.csv`) fit within Veeam's free Community Edition thresholds:

| Product | Free Community Edition Limit | Best Fit |
| :--- | :--- | :--- |
| **Veeam Backup & Replication (VBR) CE** | Up to **10 workloads** (VMs, physical servers via Agent, or NAS shares) | Small/medium core server footprints (e.g., DC, ERP, File Server, SQL) |
| **Veeam Backup for Microsoft 365 (VB365) CE** | Up to **10 users**, **10 teams**, and **1 TB** of SharePoint data | Small executive/core teams or micro-SMEs on Microsoft 365 |

> **Scaling Note:** If your organization exceeds 10 workloads or 10 M365 users, you must either upgrade to a paid Veeam license or combine VBR CE (for critical Windows/SQL servers) with **Proxmox Backup Server (PBS)** for the remaining Linux/VM infrastructure.

---

## 2. Reference Architecture (3-2-1-1-0)

```mermaid
flowchart LR
    subgraph Prod["VLAN 20: Core Servers & SaaS"]
        SRV[Windows / Linux Servers<br/>VMs & Physical Agents]
        M365[Microsoft 365 Tenant<br/>Exchange, SharePoint, OneDrive, Teams]
    end

    subgraph BackupVLAN["VLAN 30: Isolated Backup (Non-Domain Joined)"]
        VBR[Veeam B&R CE<br/>Dedicated Windows Server<br/>Local Auth + MFA]
        VB365[Veeam M365 CE<br/>Dedicated Windows Server<br/>Local Auth + MFA]
        HLR[Hardened Linux Repository<br/>XFS + chattr +i Immutability<br/>SSH Disabled After Setup]
    end

    subgraph OffSite["Off-Site / Offline Copy"]
        HLR2[Off-Site Hardened Linux Repo<br/>or Rotated Air-Gapped Disk]
        S3[S3 Object Storage<br/>VB365 CE Supported]
    end

    SRV -->|Backup Job| VBR
    VBR -->|Encrypted AES-256| HLR
    VBR -->|Backup Copy / Periodic Export| HLR2

    M365 -->|HTTPS / Modern Auth| VB365
    VB365 -->|Encrypted Object Copy| S3
```

> **Community Edition Licensing Constraint (Important):** **Veeam Backup & Replication Community Edition (VBR CE)** does **not** support direct backups or Backup Copy Jobs to S3 Object Storage / S3 Object Lock (which require a paid VUL/Enterprise license). To achieve zero-license-cost **3-2-1-1-0 immutability** with VBR CE, use a **Hardened Linux Repository (XFS with `chattr +i`)** on-premise paired with either a **second off-site Hardened Linux Repository** (via Backup Copy Job over VPN) or **rotated air-gapped USB/disk media**. Conversely, **Veeam Backup for Microsoft 365 Community Edition (VB365 CE)** natively supports S3-compatible Object Storage repositories.

### Mandatory Isolation Rules (`A.8.22`, `PR.IR-01`)
* **Never Join Veeam to Active Directory:** Install VBR/VB365 on a **workgroup** Windows Server in `VLAN 30 (BACKUP)`. If Active Directory is compromised, the attacker cannot use Domain Admin credentials to log into the Veeam console.
* **MFA on Veeam Console (`PR.AA-03`):** Enable Veeam's native **Multi-Factor Authentication (TOTP)** for all console operators.
* **Dedicated Credentials:** Use unique, complex local passwords stored in an offline/self-hosted password manager (never reuse AD or hypervisor passwords).

---

## 3. Immutability via Hardened Linux Repository (`PR.DS-11`, `A.8.13`)

ACN `PR.DS-11` requires **offline or immutable backup copies**. With Veeam CE, you can build true ransomware-proof immutability at zero software cost using a dedicated **Hardened Linux Repository (HLR)**.

### 3.1 How It Works
Veeam uses a non-root Linux service account and sets the Linux filesystem **immutable flag (`chattr +i`)** on backup files (`.vbk`, `.vib`) stored on an **XFS** filesystem (with `reflink=1` for Fast Clone). Until the configured immutability period expires (e.g., 14–30 days), **not even the Veeam administrator** can delete or alter the backups from the console.

### 3.2 Hardening Checklist for the Linux Repository
1. **Dedicated Physical Hardware:** Deploy on a dedicated bare-metal Linux server (e.g., Ubuntu LTS / Rocky Linux / Veeam Hardened Repository ISO) — **not** as a VM hosted on the same production hypervisor it backs up.
2. **XFS Filesystem:** Format the backup volume with XFS (`mkfs.xfs -b size=4096 -m reflink=1,crc=1 /dev/sdX`).
3. **Single-Use Credentials:** During repository setup in VBR, use a temporary `sudo` account to deploy the Veeam Transport Service. Once configured, **revoke `sudo` privileges** from the Veeam service account.
4. **Disable SSH Permanently:** After setup, stop and disable `sshd` (`systemctl disable --now ssh`) and block port `22/TCP` on the host firewall (`ufw`/`nftables`). Manage the host only via physical console or isolated IPMI/iLO on `VLAN 10 (MGMT)`.
5. **Time Protection (`A.8.17`):** Restrict NTP changes and monitor time drift via Zabbix/Wazuh so an attacker cannot fast-forward the system clock to expire immutability locks prematurely.
6. **Backup Encryption (`PR.DS-01`, `A.8.24`):** Enable **AES-256** encryption on every Veeam backup job and store the encryption password safely outside the Veeam server.

---

## 4. Backing Up Microsoft 365 (`A.5.23`, `PR.DS-11`)

### Why Native M365 Retention Is Not Enough
Under Microsoft's **Shared Responsibility Model**, Microsoft guarantees infrastructure uptime, **not** point-in-time recovery from ransomware, malicious insider deletion, or compromised Global Admin accounts. Relying solely on the M365 Recycle Bin does not satisfy `A.8.13` or `PR.DS-11`.

### VB365 Community Edition Baseline
* **Scope:** Back up **Exchange Online** (mailboxes + archives), **SharePoint Online**, **OneDrive for Business**, and **Microsoft Teams** data for all in-scope users (`reg-01-critical-assets.csv`).
* **Authentication (`PR.AA-03`):** Register a dedicated **Microsoft Entra ID Application** using certificate-based Modern Authentication (never legacy basic auth or a user account with MFA disabled).
* **Repository & Encryption:** Store VB365 repositories on dedicated storage in `VLAN 30` (or S3-compatible Object Storage with **Object Lock** immutability) with encryption at rest enabled (`PR.DS-01`).
* **Retention Policy:** Align snapshot retention with internal legal/operational requirements (e.g., 1–3 years) using **Snapshot-based** retention to allow clean point-in-time rollbacks before a ransomware or phishing event (`IS-1` / `IS-2`).

---

## 5. Monitoring, Verification & Restore Testing (`RC.RP-01`, `proc-02`)

* **Automated Alerts (`monitoring-wazuh-zabbix.md`):**
  * Configure VBR and VB365 to send **Syslog** events to **Wazuh** (alerting on job failures, repository modifications, and failed console logins).
  * Monitor repository free space and Veeam Windows services via **Zabbix** (alert at 85% disk usage to prevent silent backup stops).
* **Quarterly Manual Restore Test (`proc-02-backup-restore-testing.md`):**
  * **Server Restore:** At least quarterly, restore a critical VM or file-level dataset from the Hardened Linux Repository into an isolated test VLAN (`VLAN 70`), verifying boot integrity and measuring actual **RTO/RPO**.
  * **M365 Restore:** Perform a quarterly test restore of a sample mailbox item and SharePoint/OneDrive folder using **Veeam Explorer for Exchange/SharePoint** to verify backup readability.

---

## 6. Audit Evidence Checklist

Archive the following artifacts to prove compliance during ISO/IEC 27001:2022 audits and ACN inspections:

- [ ] **Immutability Configuration Proof (`PR.DS-11`):** Screenshot of the Hardened Linux Repository settings in VBR showing the active immutability retention days and confirmation that `sshd` is disabled on the Linux host.
- [ ] **Isolation & MFA Proof (`PR.AA-03`, `A.8.22`):** Verification that the Veeam server is non-domain-joined, sits in `VLAN 30`, and enforces TOTP MFA on console logins.
- [ ] **M365 Coverage Report (`A.5.23`, `A.8.13`):** Export of VB365 job logs showing successful daily backups of Exchange, SharePoint, OneDrive, and Teams.
- [ ] **Encryption Proof (`PR.DS-01`, `A.8.24`):** Export of Veeam job configurations confirming AES-256 backup encryption is enabled.
- [ ] **Quarterly Restore Test Reports (`RC.RP-01`):** Completed restore test logs (`proc-02-backup-restore-testing.md`) for both on-premise servers and Microsoft 365 data, comparing measured RTO/RPO against targets.
