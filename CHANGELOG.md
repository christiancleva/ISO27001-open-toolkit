# Changelog

All notable changes to this toolkit will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0] - 2026-12-26

First stable (*audit-ready*) release of the **Compliance-as-Code** toolkit for Information Security Management Systems (ISMS) compliant with **ISO/IEC 27001:2022/Amd 1:2024** and the Italian **NIS2** transposition (**D.Lgs. 138/2024** and **ACN Determination 379907/2025**).

### Added

#### `00-isms-core/` — ISMS Core Governance
* **`isms-scope.md` (`ISMS-CORE-01`):** Defines organizational, physical, and technological boundaries (`ISO+NIS2`, `Shared-NIS2`, `ISO-Only`), internal/external context analysis (Clause 4.1), and mandatory **ISO/IEC 27001:2022/Amd 1:2024 (Climate Action Changes)** assessment covering server rooms, HVAC, and power continuity (Clauses 4.1–4.2).
* **`raci-governance-matrix.md` (`ISMS-CORE-02`):** Complete RACI matrix enforcing Segregation of Duties (`A.5.3`, zero `A/R` overlaps) and formal accountability of the Management Body (Art. 23 D.Lgs. 138/2024).
* **`risk-assessment-methodology.md` (`ISMS-CORE-03`):** 5×5 risk assessment methodology (*Inherent* vs. *Residual* broken down into likelihood and impact), with an **at least annual** review cycle (exceeding the biennial ACN `ID.RA-05` minimum).
* **`isms-objectives-and-kpis.md` (`ISMS-CORE-04`):** Annual information security objectives and measurable KPIs (`OBJ-01` – `OBJ-06`, Clauses 6.2 & 9.1), including `100%` MFA coverage, quarterly restore tests, P1/P2 patching SLAs, and `< 2h` CSIRT triage (`Detection → T0`).
* **`soa-iso27001-nis2.csv`:** Statement of Applicability (SoA) covering all **93 Annex A controls**, mapped to the 37 ACN baseline measures (35 in Annex A + 2 in Clause 6.1 reconciled in `00-isms-core/README.md`) with a pre-Stage 1 audit warning for the 6 `TBD` controls.

#### `01-policies/` — Corporate Policy Suite (`POL-01` – `POL-07`)
* **`pol-01-information-security.md`:** Umbrella ISMS policy including documented information control via Git/YAML (Clause 7.5) and planning of changes to the ISMS (Clause 6.3).
* **`pol-02` – `pol-06`:** Dedicated policies for Access Control & IAM, Backup & Business Continuity, Incident Management & CSIRT, Hardening & Vulnerability Management, and ICT Supply Chain Security.
* **`pol-07-acceptable-use-employees.md`:** Acceptable use policy for employees including a transparency and privacy safeguards section (**Art. 4 Italian Law 300/1970 — Workers' Statute**, **GDPR Art. 13**, Garante Privacy Guidelines 1 March 2007) and disciplinary process (`A.6.4`).

#### `02-procedures/` — Standard Operating Procedures (`PROC-01` – `PROC-05`)
* Incident response and CSIRT Italy 24h/72h/30-day notification workflow (`PROC-01`), quarterly backup restore testing (`PROC-02`), ICT supplier security onboarding & qualification (`PROC-03`), user lifecycle & access reviews (`PROC-04`), and vulnerability & change management (`PROC-05`).

#### `03-registers/` — Operational CSV Registers (`reg-01` – `reg-07`)
* 7 UTF-8 (`LF`) CSV registers designed as audit-ready snapshots exportable from ITSM platforms (GLPI / Snipe-IT): Critical Assets (`reg-01`), Risk Register with `residual_likelihood`/`residual_impact` (`reg-02`), ICT Suppliers (`reg-03`), Security Incidents (`reg-04`), Non-Conformities & CAPA (`reg-05`), Training & Awareness (`reg-06`), and Endpoint Fleet Inventory (`reg-07`).

#### `04-technical-bridge/` — Technical Implementation Guides (`TECH-BRIDGE-01` – `TECH-BRIDGE-06`)
* **Linux & Active Directory Hardening (`TECH-BRIDGE-01`):** OpenSSH 8.7+ hardening with MFA (`KbdInteractiveAuthentication yes`, `UsePAM yes`, deprecated `Protocol 2` removed).
* **Wazuh & Zabbix Monitoring (`TECH-BRIDGE-02`):** Architecture using Zabbix Active Checks (`10051/TCP TLS/PSK`), Syslog over TLS (`6514/TCP`), and Italian regulatory guidance on the **Garante Privacy System Administrators Provision (27 Nov 2008)** (tamper-evident retention ≥ 6 months).
* **Network Segmentation & Firewall (`TECH-BRIDGE-03`), Immutable Backups on Proxmox PBS (`TECH-BRIDGE-04`), Immutable Backups on Veeam CE & M365 (`TECH-BRIDGE-05`):** Architectural separation between VBR CE (local/off-site Hardened Linux Repository with XFS `chattr +i`) and VB365 CE (S3 Object Storage) in compliance with Community Edition licensing limits.
* **OpenVAS/Greenbone Vulnerability Management (`TECH-BRIDGE-06`):** Scanning and remediation workflow linked to `PROC-05`.

#### `05-nis2-italy-overlay/` — Italian NIS2 / ACN Regulatory Overlay
* Gap analysis checklist covering all 37 ACN baseline measures (Annex 1), ACN Portal obligations calendar, significant incident classification (`IS-1/2/3`, Annex 3), and CSIRT Italy notification draft form.

#### `99-templates/` — Operational & Document Templates
* `template-policy.md`, `template-procedure.md`, `template-internal-audit-report.md` (with Audit Programme `9.2.2(a)` and full Clauses 4–10 + `Amd 1:2024` verification), `template-management-review.md` (with mandatory `9.3.2(a–g)` inputs, `9.3.3(a–b)` outputs, and 1:1 KPI alignment with `OBJ-01..06`), and `template-supplier-security-questionnaire.md` (14-question assessment attached to `PROC-03`).

#### Repository Quality, CI & Licensing
* **`LICENSE.md`:** Dual-licensing (**CC BY-SA 4.0** for documentation + **MIT** for scripts/CSV/CI) with an explicit corporate/SME adoption note clarifying that internal use in private repositories carries no publication obligation.
* **`.gitignore` & `.gitattributes`:** Anti-leak protection for private files/exports and `LF` line-ending normalization across all Markdown, YAML, and CSV files.
* **`.github/`:** PR and Issue templates with anti-leak checklists and a GitHub Actions workflow (`.github/workflows/lint.yml`) automatically validating YAML frontmatter, UTF-8 CSV syntax, the 93 SoA Annex A controls, and internal Markdown links.
