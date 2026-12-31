---
id: TECH-BRIDGE-04
title: Immutable Backups & Disaster Recovery with Proxmox Backup Server (PBS)
version: 1.0.0
status: draft
owner: System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.29
  - A.5.30
  - A.8.13
  - A.8.14
  - A.8.24
  - A.8.22
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.c, Art. 24.2.h
  - ACN Det. 379907/2025 - Annex 1 (PR.DS-11, RC.RP-01, ID.IM-04, PR.DS-01)
related_docs:
  - ../01-policies/pol-03-backup-and-business-continuity.md
  - ../02-procedures/proc-02-backup-restore-testing.md
  - ../03-registers/reg-01-critical-assets.csv
  - network-segmentation-firewall.md
  - monitoring-wazuh-zabbix.md
  - snippets/backup/verify_pbs_immutability.sh
---

# Immutable Backups & Disaster Recovery: Proxmox VE + PBS

> [!TIP]
> **Step-by-Step Operational Playbooks ([`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)):** [`SEC-HYP-01` Proxmox VE](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/00-hypervisors/sec-hyp-01-proxmox-ve.md) · [`SEC-HYP-03` Proxmox Backup Server](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/00-hypervisors/sec-hyp-03-proxmox-backup-server.md) · [`SEC-LNX-06` Linux Restic Client](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/10-linux-core/sec-lnx-06-backup-restic.md) · [`SEC-STG-01` NAS/SAN & WORM](https://github.com/christiancleva/sysadmin-hardening-playbooks/blob/main/15-storage-nas/sec-stg-01-nas-san-security.md)

This guide defines a ransomware-resilient backup and recovery architecture using **Proxmox Backup Server (PBS)** to satisfy **ISO/IEC 27001:2022** (`A.8.13`, `A.5.30`) and **ACN Determination 379907/2025** (`PR.DS-11`, `RC.RP-01`, `ID.IM-04`).

The core principle is **append-only immutability**: even if an attacker gains full `root` access to the production hypervisor (Proxmox VE) or Active Directory, they **cannot delete, encrypt, or prune** existing backup snapshots.

---

## 1. The 3-2-1-1-0 Strategy & Reference Architecture

To meet `PR.DS-11` (periodic backups including offline/immutable copies) and `A.8.13`, implement the **3-2-1-1-0** rule:

* **3** copies of data (1 production + 2 backups).
* **2** different storage media/systems (Production Cluster + Dedicated PBS Appliance).
* **1** copy stored **off-site** (Remote PBS via Pull-Sync or encrypted cloud storage).
* **1** copy **immutable or offline/air-gapped** (Append-only PBS datastore + ZFS immutable snapshots / offline disk or tape).
* **0** unverified errors (Automated PBS Verify jobs + quarterly manual restore tests).

```mermaid
flowchart LR
    subgraph Prod["VLAN 20: Production (Proxmox VE)"]
        PVE[Proxmox VE Cluster<br/>VMs, Containers & Configs]
    end

    subgraph OnSite["VLAN 30: Isolated Backup"]
        PBS1[On-Site PBS<br/>Append-Only Token<br/>Client-Side AES-256-GCM]
    end

    subgraph OffSite["Remote Site / Air-Gap"]
        PBS2[Off-Site PBS<br/>PULL-Only Sync Job<br/>No Inbound from Prod]
        OFF[Offline / Air-Gapped<br/>Removable Media / Tape]
    end

    PVE -->|Push 8007/TCP<br/>DatastoreBackup ONLY| PBS1
    PBS2 -.->|Pull Sync via VPN<br/>Read-Only Token| PBS1
    PBS1 -->|Monthly Export| OFF
```

---

## 2. Achieving Immutability on Proxmox Backup Server (`PR.DS-11`, `A.8.13`)

A common misconfiguration is connecting Proxmox VE to PBS using the `root@pam` account. If the hypervisor is compromised, the attacker can wipe the entire backup datastore. Use this hardened configuration instead:

### 2.1 Append-Only API Token (Least Privilege)
1. **Create a dedicated backup user on PBS:** e.g., `pve-backup@pbs` (never use `root@pam`).
2. **Generate an API Token** for `pve-backup@pbs` with **Privilege Separation** enabled.
3. **Assign strictly `DatastoreBackup` role** on the target datastore/namespace:
   * **Allowed:** Create new backups and read own snapshots.
   * **Denied:** Delete, prune, or modify existing snapshots (`DatastoreModify` and `DatastorePowerUser` must **not** be granted).
4. **Centralize Pruning & Garbage Collection:** Configure **Prune** and **Garbage Collection (GC)** schedules exclusively *locally on PBS* (managed by a separate PBS admin account protected by TOTP MFA).

### 2.2 Storage-Level & Ransomware Protection
* **Network Isolation (`A.8.22`):** Place PBS in `VLAN 30 (BACKUP)` (`network-segmentation-firewall.md`). Allow **only** `8007/TCP` from Proxmox VE nodes; block all access from `VLAN 40 (USERS)` and user VPNs.
* **No Domain Join:** Never join PBS to Active Directory. Use local authentication (`@pam` / `@pbs`) with unique credentials stored in an offline/self-hosted password manager and **MFA (TOTP)** enabled on `root@pam`.
* **ZFS Snapshots (Extra Layer):** If PBS runs on ZFS, configure automated local ZFS snapshots (e.g., via `sanoid`) with a retention lock, or use a PBS **Removable Datastore** rotated offline to guarantee true air-gap protection against administrative compromise.

### 2.3 Client-Side Encryption (`PR.DS-01`, `A.8.24`)
* Enable **Client-Side Encryption (AES-256-GCM)** on Proxmox VE before data leaves the hypervisor.
* Store the **Encryption Key** (`.enc` file + Paper Key QR code) in at least two secure locations **outside** the Proxmox cluster (e.g., encrypted password manager + physical safe). Without this key, off-site backups cannot be restored.

---

## 3. Off-Site Replication via Pull-Sync (`A.5.30`, `PR.DS-11`)

Never push backups from the primary site to the off-site PBS. Always use **Pull-based Sync Jobs**:

1. On **On-Site PBS (`PBS1`)**, create a read-only user/token (`sync-reader@pbs`) with the **`DatastoreReader`** role only.
2. On **Off-Site PBS (`PBS2`)**, configure a **Sync Job** over an encrypted WireGuard/IPsec tunnel to pull snapshots from `PBS1` on a daily schedule.
3. Configure firewall rules so `PBS1` **cannot initiate connections** to `PBS2`. Even if `PBS1` is completely compromised, `PBS2` remains untouched and retains its independent prune schedule.

> **Non-VM Assets:** Use `proxmox-backup-client` (Linux) or automated encrypted exports to back up critical configurations not running as VMs (e.g., `pfSense/OPNsense` XML configs, switch configs, Docker volumes, and `03-registers/`).

---

## 4. Automated Verification & Restore Testing (`RC.RP-01`, `proc-02`)

An untested backup is not a backup. Combine automated integrity checks with scheduled manual restores:

### 4.1 Automated PBS Verify Jobs (Weekly)
* Enable scheduled **Verify Jobs** on both `PBS1` and `PBS2` (e.g., weekly, re-verifying snapshots older than 30 days).
* PBS validates chunk SHA-256 checksums to detect silent data corruption (bit rot) before an incident occurs.
* Forward PBS job success/failure logs to **Wazuh** and monitor datastore capacity/job status via **Zabbix** (`monitoring-wazuh-zabbix.md`) to catch silent backup failures (`IS-2` / `IS-3` prevention).

### 4.2 Quarterly Manual Restore Test (`proc-02-backup-restore-testing.md`)
At least **once per quarter**, perform a real restore of at least one critical asset from `reg-01-critical-assets.csv` (rotating between Domain Controller, File Server, ERP/DB, and Firewall config):

1. Restore the VM/container to an **isolated test VLAN** (`VLAN 70: OT-LAB`, no network bridge to production).
2. Boot the restored system and verify OS integrity, service startup, and sample data readability.
3. Measure actual **Recovery Time (RTO)** and **Recovery Point (RPO)** against the targets declared in `reg-01-critical-assets.csv`.
4. Document the outcome (screenshots, timestamps, pass/fail) in the restore test log (`proc-02-backup-restore-testing.md`).

---

## 5. Audit Evidence Checklist

Archive the following artifacts to demonstrate compliance during ISO/IEC 27001:2022 audits and ACN inspections:

- [ ] **PBS Permissions & Immutability Proof (`PR.DS-11`):** Screenshot/export of PBS Access Control showing `pve-backup@pbs` restricted strictly to `DatastoreBackup` (no delete/prune rights).
- [ ] **Off-Site Sync & Encryption Proof (`PR.DS-01`, `A.8.13`):** Export of PBS Sync Job logs (`PBS2` pulling from `PBS1`) and confirmation that encryption is active (`encrypted: true`).
- [ ] **Automated Verify Logs:** Last 30–90 days of PBS Verification Job logs showing `0` corrupted chunks.
- [ ] **Quarterly Restore Test Reports (`RC.RP-01`):** Completed restore test records from `proc-02-backup-restore-testing.md` with measured RTO/RPO vs. targets.
- [ ] **Alerting Integration Proof:** Evidence that backup failures or datastore capacity greater than 85% trigger alerts in Zabbix/Wazuh.
- [ ] **Automated Read-Only Evidence Script (`v1.1.0`):** Run [`snippets/backup/verify_pbs_immutability.sh`](snippets/backup/verify_pbs_immutability.sh) directly on the PBS host (`sudo ./verify_pbs_immutability.sh --export /root/private-audits`) to collect a timestamped snapshot of datastores, token ACLs, and Verify/Sync/Prune jobs.
