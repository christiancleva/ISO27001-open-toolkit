---
id: AUD-YYYY-XX
title: Rapporto di Audit Interno SGSI (ISO/IEC 27001:2022 & NIS2)
version: "1.0.0"
status: draft
owner: Internal Auditor / IT Manager
last_updated: YYYY-MM-DD
iso_27001_2022:
  - Clause 9.2
  - "ISO/IEC 27001:2022/Amd 1:2024 (Climate Action Changes)"
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 23, Art. 24"
  - "Determinazione ACN 379907/2025 - Allegato 1 (ID.IM-01)"
related_docs:
  - "../00-isms-core/isms-scope.md"
  - "../00-isms-core/isms-objectives-and-kpis.md"
  - "../00-isms-core/soa-iso27001-nis2.csv"
  - "../03-registers/reg-05-non-conformities-capa.csv"
  - "../05-nis2-italy-overlay/nis2-gap-analysis-checklist.md"
  - "template-management-review.md"
---

# Rapporto di Audit Interno SGSI — `[Anno / Ciclo]`

## 1. Programma di Audit e Dati Generali (Clausola 9.2.2)

### 1.1 Programma di Audit (`9.2.2(a)`)
* **Frequenza Pianificata:** Almeno **annuale** (prima del Riesame della Direzione), con eventuali audit straordinari a seguito di incidenti significativi (`IS-1/2/3`) o modifiche sostanziali del perimetro.
* **Copertura del Ciclo:** Copertura **annuale integrale** di tutte le Clausole 4–10 e delle 37 misure base ACN; copertura **annuale** (o su ciclo triennale per aree a basso rischio) di tutti i controlli applicabili dell'Annex A (`soa-iso27001-nis2.csv`).
* **Metodi e Criteri di Campionamento:** Interviste al personale chiave, esame documentale (policy, registri, verbali) e verifiche tecniche a campione (*walkthrough* su configurazioni reali, export GLPI/AD/Wazuh/PBS, log di restore e ticket, supportati dagli script read-only in [`../04-technical-bridge/snippets/`](../04-technical-bridge/snippets/README.md): `verify_linux_baseline.yml`, `audit_ad_baseline.ps1`, `verify_pbs_immutability.sh`). Campione selezionato in base a criticità NIS2 (`ISO+NIS2` / `Shared-NIS2`), rischi alti in `reg-02` e risultati degli audit precedenti.

### 1.2 Dati della Sessione di Audit
* **Data/e di svolgimento:** `YYYY-MM-DD`
* **Auditor Interno (indipendente dall'area auditata):** `[Nome / Ruolo o Consulente Esterno]`
* **Personale Intervistato:** `[es. Direzione, IT Manager, System Administrator, Referente CSIRT, HR]`
* **Perimetro Verificato:** `[es. Intero SGSI ISO/IEC 27001:2022 (Clausole 4–10 + Annex A) e 37 Misure Base ACN Allegato 1 su perimetro ISO+NIS2 e Shared-NIS2]`
* **Criteri di Audit:** ISO/IEC 27001:2022/Amd 1:2024, D.Lgs. 138/2024, Determinazione ACN 379907/2025, Policy `POL-00..07` e Procedure `PROC-01..05`.

---

## 2. Sintesi delle Verifiche e Campionamento Evidenze

### 2.1 Requisiti di Sistema SGSI (Clausole 4–10 ISO/IEC 27001:2022)

| Clausola ISO 27001 | Area Verificata | Evidenze Oggettive Esaminate | Esito (`OK` / `NC` / `OFI`) |
| :--- | :--- | :--- | :---: |
| **Cl. 4.1 – 4.3 + Amd 1:2024** | Contesto, parti interessate, perimetro e fattori climatici | `isms-scope.md` aggiornato, valutazione impatti climatici su sala server/HVAC, distinzione `ISO+NIS2` / `ISO-Only` | `[OK]` |
| **Cl. 5.1 – 5.3** | Leadership, Policy e Ruoli (Art. 23 NIS2) | Approvazione annuale `POL-00..07`, `raci-governance-matrix.md` (senza conflitti `A/R`), nomine PdC/CSIRT | `[OK]` |
| **Cl. 6.1.2 – 6.1.3 & 8.2 – 8.3** | Valutazione, trattamento rischi e SoA | `risk-assessment-methodology.md`, `reg-02-risk-register.csv` (riesame annuale, `residual_score`), `soa-iso27001-nis2.csv` | `[OK]` |
| **Cl. 6.2 & 9.1** | Obiettivi di sicurezza e KPI misurabili | `isms-objectives-and-kpis.md` (`OBJ-01..06`), misurazioni periodiche e scostamenti | `[OK]` |
| **Cl. 6.3** | Pianificazione delle modifiche al SGSI | Gestione modifiche strutturali/infrastrutturali (`PROC-05`, verbali Direzione) | `[OK]` |
| **Cl. 7.2 – 7.3** | Competenze e consapevolezza | `reg-06-training-awareness.csv`, formazione CdA Art. 23, awareness dipendenti / *AI Literacy* (`POL-07`) e firme `POL-00` | `[OK]` |
| **Cl. 7.5** | Informazioni documentate | Versionamento Git/frontmatter YAML, controllo revisioni, disponibilità e protezione documenti | `[OK]` |
| **Cl. 9.3** | Riesame della Direzione | Verbale `template-management-review.md` anno precedente (tutti gli input `9.3.2(a–g)` e output `9.3.3`) | `[OK]` |
| **Cl. 10.1 – 10.2** | Non Conformità, CAPA e miglioramento | `reg-05-non-conformities-capa.csv`, verifica efficacia chiusure NC precedenti | `[OK]` |

### 2.2 Controlli Annex A e Misure Base ACN (Allegato 1)
* **Controllo Accessi & IAM (`POL-02`, `PROC-04`):** `[es. Verificato export trimestrale Domain Admins, MFA 100% su VPN/M365, offboarding ultimo dipendente]`
* **Backup & Continuità (`POL-03`, `PROC-02`):** `[es. Verificata immutabilità PBS/Veeam HLR e report ultimo restore test trimestrale entro RTO/RPO]`
* **Incidenti & Monitoraggio (`POL-04`, `PROC-01`, `reg-04`):** `[es. Verificata copertura agent Wazuh/Zabbix, retention log AdS ≥ 6 mesi e modulo CSIRT 24h]`
* **Vulnerabilità & Rete (`POL-05`, `PROC-05`):** `[es. Verificati ultimi report OpenVAS, SLA patching P1/P2 e segmentazione VLAN]`
* **Supply Chain & Asset (`POL-06`, `PROC-03`, `reg-01/03/07`):** `[es. Verificato export GLPI/reg-07, questionari fornitori TMPL-SUP-01 e aggiornamento Portale ACN entro 31 maggio]`

---

## 3. Rilievi Emersi (Non Conformità e Opportunità di Miglioramento)
Tutte le Non Conformità (**NC Maggiori** e **NC Minori**) devono essere trasferite in `../03-registers/reg-05-non-conformities-capa.csv`.

| ID Rilievo | Tipologia (`NC Maggiore` / `NC Minore` / `OFI`) | Rif. ISO / ACN | Descrizione Oggettiva del Rilievo | ID in `reg-05` |
| :--- | :---: | :--- | :--- | :---: |
| `FND-01` | `NC Minore` | `A.5.18 / PR.AA-01` | `[Esempio: Export trimestrale gruppi admin Q3 non archiviato]` | `NC-2026-001` |
| `FND-02` | `OFI` | `A.8.13 / PR.DS-11` | `[Esempio: Automatizzare l'export trimestrale da GLPI verso reg-07]` | `N/A` |

---

## 4. Conclusioni dell'Auditor
* **Giudizio sintetico di conformità:** `[es. Il SGSI risulta conforme alle Clausole 4–10 ISO/IEC 27001:2022/Amd 1:2024 e operativo sulle 37 misure base ACN; le NC minori rilevate non compromettono l'efficacia complessiva del sistema.]`
* **Prossimo Audit Pianificato:** `YYYY-MM-DD`
* **Firma Auditor:** `___________________________` | **Presa visione Direzione:** `___________________________`
