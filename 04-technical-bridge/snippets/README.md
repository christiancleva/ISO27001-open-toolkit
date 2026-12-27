# Technical Snippets — Ready-to-Use Compliance-as-Code Artifacts

This directory contains executable, production-ready configuration snippets and read-only audit playbooks supporting the guides in [`04-technical-bridge/`](../README.md). All files in this directory are released under the **MIT License**.

## Snippet Inventory

| File | Stack | Purpose | ISO/IEC 27001:2022 | NIS2 / ACN (Annex 1 & 3) & Italian Law |
| :--- | :--- | :--- | :--- | :--- |
| **[`wazuh/local_rules_nis2_iso27001.xml`](wazuh/local_rules_nis2_iso27001.xml)** | Wazuh SIEM | 9 custom rules (`100101–100109`): SSH/`sudo` audit, `root` login alerts, SSH/sudoers FIM (`550/553/554`), Windows AD privileged groups (`4728/4732`), Event Log cleared (`1102`), new accounts (`4720`), agent disconnect (`504`), and ransomware FIM burst (`IS-2`). | `A.5.16`, `A.5.18`, `A.8.2`, `A.8.7`, `A.8.9`, `A.8.15`, `A.8.16` | `PR.AA-01`, `PR.AA-05`, `PR.PS-04`, `DE.CM-01` (`IS-2`) + *Garante Privacy AdS (27/11/2008)* |
| **[`zabbix/template_nis2_linux_compliance.yaml`](zabbix/template_nis2_linux_compliance.yaml)** | Zabbix 6.4 / 7.0+ | Active-check (`10051/TCP`) Linux template monitoring Wazuh Agent (`systemd.unit.info`), NTP drift (`> 5s`), active heartbeat (`IS-3`), and `/` capacity (`85%/95%`). | `A.8.6`, `A.8.16`, `A.8.17` | `DE.CM-01`, `PR.PS-04` (`IS-3`) |
| **[`zabbix/template_nis2_windows_compliance.yaml`](zabbix/template_nis2_windows_compliance.yaml)** | Zabbix 6.4 / 7.0+ | Active-check (`10051/TCP`) Windows Server/AD template monitoring `WazuhSvc`, Antimalware/EDR (`WinDefend`), NTP drift, heartbeat (`IS-3`), and `C:` capacity (`85%/95%`). | `A.8.6`, `A.8.7`, `A.8.16`, `A.8.17` | `DE.CM-01`, `DE.CM-09`, `PR.PS-04` (`IS-2`, `IS-3`) |
| **[`ansible/verify_linux_baseline.yml`](ansible/verify_linux_baseline.yml)** *(+ [`inventory.ini.example`](ansible/inventory.ini.example))* | Ansible | Read-only audit playbook (`--check` safe) verifying OpenSSH core hardening & MFA (`sshd -T`), Wazuh/Zabbix agents, active host firewall, NTP sync, and optional CSV report export. | `A.8.2`, `A.8.5`, `A.8.9`, `A.8.16`, `A.8.17`, `A.8.20` | `PR.AA-01`, `PR.AA-03`, `PR.PS-04`, `PR.IR-01`, `DE.CM-01` |
| **[`windows/audit_ad_baseline.ps1`](windows/audit_ad_baseline.ps1)** | PowerShell (AD) | Read-only audit script extracting privileged group members (`Domain/Enterprise/Schema Admins`, `Administrators`, `Backup Operators`), inactive enabled accounts (`> 90d`, excluding new accounts), `PasswordNeverExpires`/`PasswordNotRequired` flags, Default Domain Policy, and Fine-Grained PSOs. | `A.5.17`, `A.5.18`, `A.8.2`, `A.8.5` | `PR.AA-01`, `PR.AA-05` |
| **[`backup/verify_pbs_immutability.sh`](backup/verify_pbs_immutability.sh)** | Bash (Proxmox PBS) | Read-only audit script extracting PBS datastores, disk usage (`>= 85%`), ACL/token append-only verification (`DatastoreBackup` without `Modify`/`Admin`), Verify/Sync/Prune jobs, and recent task errors. | `A.5.30`, `A.8.6`, `A.8.13` | `PR.DS-11`, `RC.RP-01`, `PR.AA-01` |

---

## Quick Deployment & Verification

### 1. Wazuh Custom Rules (`100101–100109`)
1. Copy `wazuh/local_rules_nis2_iso27001.xml` to `/var/ossec/etc/rules/` on the Wazuh Manager.
2. Validate rule syntax before restarting:
   ```bash
   sudo /var/ossec/bin/wazuh-logtest -t
   sudo systemctl restart wazuh-manager
   ```

### 2. Zabbix Compliance Templates (Linux & Windows)
1. In the Zabbix Web UI (**6.4 or 7.0+**), navigate to **Data collection → Templates → Import**.
2. Upload `zabbix/template_nis2_linux_compliance.yaml` and/or `zabbix/template_nis2_windows_compliance.yaml` and link them to your Linux/Windows host groups. Both templates are **collision-safe** and can coexist with the official *"Linux/Windows by Zabbix agent active"* templates.
3. Ensure `zabbix-agent2` is configured for **Active Checks** (`ServerActive=<Zabbix-IP>`, port `10051/TCP` with TLS/PSK) as defined in [`monitoring-wazuh-zabbix.md`](../monitoring-wazuh-zabbix.md). Customize thresholds or EDR service names (e.g., `{$AV.WIN.SERVICE}`) via Template/Host Macros.

### 3. Ansible Read-Only Baseline Audit
1. Copy `ansible/inventory.ini.example` to a private `inventory.ini` file and populate your internal server IPs.
2. Run the playbook during internal audits (`AUD-YYYY-XX`) without making any changes to target hosts:
   ```bash
   # Console-only summary
   ansible-playbook -i private/inventory.ini ansible/verify_linux_baseline.yml

   # Console summary + UTF-8 CSV audit report exported to private/
   ansible-playbook -i private/inventory.ini ansible/verify_linux_baseline.yml -e "audit_report_dir=./private"
   ```

### 4. Active Directory Read-Only Baseline Audit (PowerShell)
Run the script from a Domain Controller or an administrative workstation with the **RSAT ActiveDirectory** module installed to collect quarterly access review evidence (`PROC-04` / `AUD-YYYY-XX`):
```powershell
# Console-only output (default 90-day inactivity threshold)
.\windows\audit_ad_baseline.ps1

# Export UTF-8 CSV audit evidence to a private local folder
.\windows\audit_ad_baseline.ps1 -InactiveDays 90 -ExportPath "C:\Audits\2026-Q4"
```

### 5. Proxmox Backup Server (PBS) Immutability Audit (Bash)
Run the script directly on your **Proxmox Backup Server** host before quarterly restore tests (`PROC-02`) or internal audits (`AUD-YYYY-XX`) to verify append-only token permissions and verify/sync job status:
```bash
chmod +x backup/verify_pbs_immutability.sh

# Console-only output
sudo ./backup/verify_pbs_immutability.sh

# Export timestamped audit evidence to a private local folder
sudo ./backup/verify_pbs_immutability.sh --export /root/private-audits
```

> **Anti-Leak Reminder:** Store private inventories and exported CSV files exclusively in a private internal archive (never commit real Active Directory exports or production IPs to a public repository).

> **Lab-First Notice:** Always validate custom SIEM rules and templates in a staging/lab environment before deploying to production servers.
