---
id: ISMS-CORE-02
title: Matrice RACI di Governance SGSI e NIS2
version: "1.0.0"
status: draft
owner: Management / CISO
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - Clause 5.3
  - A.5.2
  - A.5.4
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 7, Art. 23, Art. 24, Art. 25"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.RR-02)"
related_docs:
  - "isms-scope.md"
  - "soa-iso27001-nis2.csv"
  - "../05-nis2-italy-overlay/acn-obligations-calendar.md"
---

# Matrice RACI — Governance SGSI (ISO 27001) e NIS2

Questo documento definisce formalmente l'organizzazione per la sicurezza informatica, i ruoli e le responsabilità (**ISO/IEC 27001:2022 — Clausola 5.3 / A.5.2** e **ACN Det. 379907/2025 — `GV.RR-02`**).

**Legenda RACI:**
* **R (Responsible):** Chi esegue operativamente l'attività.
* **A (Accountable):** Chi approva e ha la responsabilità finale (uno solo per riga).
* **C (Consulted):** Chi viene consultato prima di decidere o agire.
* **I (Informed):** Chi viene informato dell'esito.

---

## 1. Ruoli Chiave e Nomine Formali

| Sigla | Ruolo | Nominativo / Funzione Aziendale | Note NIS2 / ISO |
| :--- | :--- | :--- | :--- |
| **MGMT** | **Organo di Amministrazione** | `[CdA / Amministratore Unico]` | Responsabilità diretta ex Art. 23 D.Lgs. 138/2024. |
| **PDC** | **Punto di Contatto ACN** | `[Nome, Cognome]` *(Sostituto: `[Nome]`)* | Interlocutore ufficiale sul Portale ACN (Art. 7). |
| **CSIRT** | **Referente CSIRT** | `[Nome, Cognome]` *(Sostituto: `[Nome]`)* | Gestione operativa notifiche incidenti Art. 25. |
| **SYS** | **System Administrator / IT** | `[Nome, Cognome / Team IT]` | Implementazione controlli tecnici, hardening, backup, SIEM. |
| **DPO** | **DPO / Referente Privacy** | `[Nome / Consulente esterno]` | Coordinamento data breach GDPR (72h). |
| **SUP** | **Fornitori ICT Critici** | `[MSP / Vendor]` | Supporto specialistico secondo SLA contrattuali (`GV.SC-02`). |

> **Nota per PMI:** In organizzazioni snelle, uno stesso professionista può ricoprire più ruoli operativi (es. `SYS` + `CSIRT`), purché resti chiara la separazione tra esecuzione tecnica (`R`) e approvazione/sorveglianza dell'Organo di Amministrazione (`A`).

---

## 2. Matrice delle Responsabilità (RACI)

| Processo / Attività | MGMT | PDC | CSIRT | SYS | DPO | SUP | Riferimento Toolkit |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Approvazione Policy, SoA e Piano Rischi** *(Art. 23)* | **A** | C | C | **R** | I | I | `01-policies/`, `soa-iso27001-nis2.csv` |
| **Riesame Annuale Policy e SGSI** *(`GV.PO-02`, Cl. 9.3)* | **A** | **R** | C | **R** | C | I | `acn-obligations-calendar.md`, `template-management-review.md` |
| **Aggiornamenti Annuali Portale ACN** *(IP, domini, servizi)* | **A** | **R** | C | C | I | I | `acn-obligations-calendar.md` |
| **Gestione Inventario Asset e Rischi** *(`ID.AM`, `ID.RA`)* | **A** | I | C | **R** | C | C | `risk-assessment-methodology.md`, `reg-01`, `reg-02`, `reg-07` |
| **Hardening, Patching e Vulnerability Scan** *(`PR.PS`, `ID.RA-01`)* | **A** | I | C | **R** | I | C | `pol-05`, `proc-05`, `hardening-linux-and-ad.md`, `vulnerability-management-openvas.md` |
| **Gestione Accessi, IAM, MFA e Offboarding** *(`PR.AA`)* | **A** | I | I | **R** | I | C | `pol-00`, `pol-02`, `proc-04`, `hardening-linux-and-ad.md` |
| **Backup Immutabili e Test di Restore** *(`PR.DS-11`, `RC.RP-01`)* | **A** | I | I | **R** | I | C | `pol-03`, `proc-02`, `immutable-backup-proxmox-pbs.md`, `immutable-backup-veeam-m365.md` |
| **Monitoraggio SIEM / Rete e Triage Alert** *(`DE.CM`)* | I | I | **A** | **R** | I | C | `04-technical-bridge/monitoring-wazuh-zabbix.md` |
| **Contenimento Tecnico Incidenti** *(`RS.MA-01`)* | I | I | **A** | **R** | C | **R** | `proc-01-csirt-incident-workflow.md` |
| **Notifica Incidenti a CSIRT Italia (24h/72h/30gg)** *(Art. 25)* | **A** | C | **R** | C | C | I | `acn-significant-incidents-all3.md`, `form-csirt-notification-draft.md`, `reg-04` |
| **Valutazione Data Breach GDPR (72h)** | **A** | I | C | C | **R** | I | `pol-04-incident-management-csirt.md`, `reg-04` |
| **Valutazione e Onboarding Fornitori ICT e IA** *(`GV.SC`)* | **A** | I | C | **R** | C | C | `pol-06`, `pol-07`, `proc-03`, `reg-03-suppliers-inventory.csv` |
| **Formazione Management, Dipendenti e AI Literacy** *(Art. 23, `PR.AT-01`, Art. 4 AI Act)* | **A** | **R** | C | C | C | I | `pol-00`, `pol-07`, `reg-06-training-awareness.csv`, `acn-obligations-calendar.md` |
| **Audit Interno e Gestione NC/CAPA** *(Cl. 9.2, 10.2, `ID.IM-01`)* | **A** | **R** | C | C | I | I | `template-internal-audit-report.md`, `reg-05-non-conformities-capa.csv` |

---

## 3. Approvazione

| Versione | Data | Approvato da (Organo di Amministrazione) | Note |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `YYYY-MM-DD` | `[Firma / Verbale CdA]` | Prima emissione e assegnazione ruoli SGSI/NIS2 |
