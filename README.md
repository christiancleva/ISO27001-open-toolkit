# ISO/IEC 27001:2022 & NIS2 Italy Open Toolkit (`v1.2.0`)

[![Version](https://img.shields.io/badge/version-1.2.0-blue.svg)]()
[![Standard](https://img.shields.io/badge/ISO%2FIEC-27001%3A2022%2FAmd%201%3A2024-green.svg)]()
[![NIS2](https://img.shields.io/badge/NIS2%20Italy-D.Lgs.%20138%2F2024%20%7C%20ACN%20379907%2F2025-orange.svg)]()
[![Companion](https://img.shields.io/badge/companion-sysadmin--hardening--playbooks-purple.svg)](https://github.com/christiancleva/sysadmin-hardening-playbooks)

> 🇮🇹 **Versione Italiana disponibile qui:** [`README.it.md`](README.it.md)

A practical, audit-ready, sysadmin-friendly compliance toolkit designed for **Italian SMEs** aligning simultaneously with **ISO/IEC 27001:2022** and the **NIS2 Directive** (**D.Lgs. 138/2024**, **ACN Determination 379907/2025**, and **ACN Determination 314287/2026**) as **Important Entities (*Soggetti Importanti*)**.

### Design Philosophy
* **Lean "7+1" Policy Architecture:** 1 plain-language Employee Acceptable Use Policy (`POL-00`) ready for HR onboarding, plus 7 core operational policies (`POL-01`–`POL-07`) covering 100% of ISO 27001 Annex A, ACN Annex 1, and SME **AI Governance** (EU AI Act / Italian Law 132/2025) without creating annual Board review debt under Art. 23.
* **Modular NIS2 Overlay:** Keep your ISO/IEC 27001:2022 core clean; the Italian regulatory delta (37 baseline measures, ACN portal calendar, `IS-1`/`IS-2`/`IS-3` notifications) lives in `05-nis2-italy-overlay/`.
* **Sysadmin Technical Bridge & Compliance-as-Code (`v1.2.0`):** Every compliance requirement maps directly to real, open-source or zero-license-cost implementations (**Wazuh**, **Zabbix**, **pfSense/OPNsense**, **Proxmox VE/PBS**, **Veeam CE + M365**, **Greenbone/OpenVAS**) plus ready-to-use executable snippets in [`04-technical-bridge/snippets/`](04-technical-bridge/snippets/README.md) (Wazuh XML rules, Zabbix Linux/Windows templates, Ansible & PowerShell/Bash read-only audit scripts). For step-by-step operational hardening runbooks, see the companion repository **[`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)** (37 playbooks across 8 infrastructure domains).
* **Obsidian & Git Ready:** Standardized English YAML frontmatter across all Markdown files and GitHub-renderable CSV registers.

---

## Repository Architecture

Each folder is self-contained and includes its own `README.md` index so the toolkit can grow without breaking the root documentation.

```mermaid
flowchart TB
    CORE["00-isms-core/<br/>Scope, RACI & SoA"] --> POL["01-policies/<br/>'7+1' Policy Suite"]
    POL --> PROC["02-procedures/<br/>Operational SOPs & Audit Trails"]
    PROC --> REG["03-registers/<br/>Live CSV Registers"]
    POL -.-> TECH["04-technical-bridge/<br/>Sysadmin Guides (EN)"]
    CORE -.-> NIS2["05-nis2-italy-overlay/<br/>ACN / NIS2 Delta (IT)"]
```

| Folder                                                 | Role             | Language | Contents & Index                                                                            |
| :----------------------------------------------------- | :--------------- | :------: | :------------------------------------------------------------------------------------------ |
| **[`00-isms-core/`](00-isms-core/)**                   | Core Governance  | IT / EN  | ISMS Scope (`Amd 1:2024`), RACI Matrix, Risk Methodology, Objectives/KPIs (`6.2`/`9.1`), and 93-control SoA. |
| **[`01-policies/`](01-policies/)**                     | Policy Suite     |    IT    | Lean "7+1" policy set (`POL-00` Employee AUP with Art. 4 Statuto Lavoratori + 7 core IT/Governance/AI policies). |
| **[`02-procedures/`](02-procedures/)**                 | Operational SOPs |    IT    | 5 step-by-step workflows with built-in Audit Trail tables for recurring checks.                              |
| **[`03-registers/`](03-registers/)**                   | Live Registers   | EN / IT  | 7 GitHub-friendly CSV templates (Critical Assets, Risks, Suppliers, Incidents, NC/CAPA, Training, Fleet).    |
| **[`04-technical-bridge/`](04-technical-bridge/)**     | Technical Guides |    EN    | 6 open-source sysadmin guides + MIT-licensed executable [`snippets/`](04-technical-bridge/snippets/README.md) (`v1.1.0`). |
| **[`05-nis2-italy-overlay/`](05-nis2-italy-overlay/)** | Regulatory Delta |    IT    | Italian NIS2 specifics: 37-measure gap checklist, ACN calendar, `IS-1..IS-3` & CSIRT forms.                  |
| **[`99-templates/`](99-templates/)**                   | Templates        | IT / EN  | 5 templates: Policy, Procedure, Internal Audit (`9.2`), Management Review (`9.3`), Supplier Questionnaire.   |

---

## Compliance Coverage Matrix (ISO/IEC 27001:2022 + NIS2 / ACN)

| Domain | ISO/IEC 27001:2022 | ACN Det. 379907/2025 (Annex 1 & 3) | Policies & Procedures | Technical Bridge & Registers |
| :--- | :--- | :--- | :--- | :--- |
| **Governance & Risk** | `Cl. 4–6`, `A.5.1–A.5.4`, `A.5.31`, `A.6.3` | `GV.OC-04`, `GV.RM-03`, `GV.RR-02/04`, `GV.PO-01/02`, `ID.RA-05/06`, `ID.IM-01`, `PR.AT-01` | `POL-00`, `POL-01` | `00-isms-core/`, `reg-02`, `acn-obligations-calendar.md` |
| **Access Control & IAM** | `A.5.11`, `A.5.15–A.5.18`, `A.6.7`, `A.8.2–A.8.5` | `PR.AA-01`, `PR.AA-03`, `PR.AA-05`, `PR.AA-06`, `PR.DS-01` | `POL-00`, `POL-02`, `PROC-04` | `hardening-linux-and-ad.md`, `network-segmentation-firewall.md` |
| **Backup & Continuity** | `A.5.29`, `A.5.30`, `A.8.6`, `A.8.13`, `A.8.14` | `PR.DS-11`, `ID.IM-04`, `RC.RP-01` | `POL-03`, `PROC-02` | `immutable-backup-proxmox-pbs.md`, `immutable-backup-veeam-m365.md`, `reg-01` |
| **Detection & Incidents** | `A.5.5`, `A.5.24–A.5.28`, `A.6.8`, `A.8.15–A.8.17` | `DE.CM-01`, `PR.PS-04`, `RS.MA-01`, `RS.CO-02`, `IS-1`, `IS-2`, `IS-3` | `POL-04`, `PROC-01` | `monitoring-wazuh-zabbix.md`, `acn-significant-incidents-all3.md`, `form-csirt-notification-draft.md` |
| **Vulnerabilities & Network** | `A.5.6–A.5.7`, `A.8.7–A.8.9`, `A.8.20–A.8.25`, `A.8.31–A.8.34` | `ID.RA-01`, `ID.RA-08`, `PR.PS-02`, `PR.PS-06`, `PR.IR-01`, `PR.DS-02`, `DE.CM-09` | `POL-05`, `PROC-05` | `vulnerability-management-openvas.md`, `network-segmentation-firewall.md`, `hardening-linux-and-ad.md` |
| **Supply Chain & Cloud** | `A.5.19–A.5.23`, `A.6.6`, `A.7.6`, `A.8.30` | `GV.SC-01/02/04/05/07`, `ID.AM-04` | `POL-06`, `PROC-03` | `reg-03-suppliers-inventory.csv`, `immutable-backup-veeam-m365.md` |
| **AI Governance & Safe Use** | `A.5.10`, `A.5.12`, `A.5.23`, `A.5.31–A.5.32`, `A.5.34`, `A.6.3`, `A.8.12` | `GV.PO-01`, `GV.SC-01`, `ID.AM-04`, `PR.AT-01`, `PR.DS-01` *(+ EU AI Act / L. 132/2025)* | `POL-07`, `POL-00`, `PROC-03` | `reg-03-suppliers-inventory.csv`, `reg-06-training-awareness.csv`, `network-segmentation-firewall.md` |

---

## Quick-Start Adoption Guide (`v1.2.0`)

1. **Fork or Clone into a Private Repository:** Never commit real IP addresses, employee names, or risk registers to a public repository.
2. **Define Scope & Roles:** Customize `00-isms-core/isms-scope.md` (including `Amd 1:2024` climate assessment), `raci-governance-matrix.md`, `risk-assessment-methodology.md`, and `isms-objectives-and-kpis.md`.
3. **Populate Live Registers:** Replace the sanitized example rows in `03-registers/` (`reg-01` – `reg-07`) with your real assets, risks, ICT/cloud suppliers, incidents, CAPA, training, and endpoint fleet.
4. **Run the NIS2 Gap Analysis:** Walk through `05-nis2-italy-overlay/nis2-gap-analysis-checklist.md` (37 measures), resolve the 6 `TBD` rows, and update `status` in `00-isms-core/soa-iso27001-nis2.csv`.
5. **Approve Policies (Art. 23):** Customize placeholders (`[Nome Azienda]`) in `01-policies/`, obtain formal Management/Board approval (`status: approved`), and collect employee signatures on `pol-00-acceptable-use-employees.md`.
6. **Implement, Deploy Snippets & Collect Evidence:** Follow the guides and executable MIT snippets in `04-technical-bridge/` (`snippets/`), log recurring checks in `02-procedures/`, and archive Internal Audit (`9.2`) & Management Review (`9.3`) records using `99-templates/`.

> **Disclaimer:** This toolkit is an open-source operational accelerator and does not constitute formal legal advice. Always validate final regulatory submissions with your DPO, legal counsel, or accredited ISO/IEC 27001 auditor.
