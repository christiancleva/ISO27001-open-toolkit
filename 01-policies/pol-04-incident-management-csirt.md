---
id: POL-04
title: Politica di Gestione degli Incidenti di Sicurezza e Notifiche CSIRT Italia
version: 1.0.0
status: draft
owner: CSIRT Referent / IT Manager
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.5
  - A.5.24
  - A.5.25
  - A.5.26
  - A.5.27
  - A.5.28
  - A.6.8
  - A.8.15
  - A.8.16
  - A.8.17
  - A.5.34
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.b, Art. 25
  - Determinazione ACN 379907/2025 - Allegato 1 (DE.CM-01, PR.PS-04, RS.MA-01, RS.CO-02)
  - Determinazione ACN 379907/2025 - Allegato 3 (IS-1, IS-2, IS-3)
related_docs:
  - ../02-procedures/proc-01-csirt-incident-workflow.md
  - ../05-nis2-italy-overlay/acn-significant-incidents-all3.md
  - ../05-nis2-italy-overlay/form-csirt-notification-draft.md
  - ../00-isms-core/raci-governance-matrix.md
technical_bridge:
  - ../04-technical-bridge/monitoring-wazuh-zabbix.md
---

# [POL-04] - Politica di Gestione degli Incidenti e Notifiche CSIRT Italia

## 1. Scopo e Obiettivi
Definire i principi, i ruoli e le tempistiche obbligatorie per rilevare, classificare, contenere e notificare gli incidenti di sicurezza informatica, garantendo la conformità a **ISO/IEC 27001:2022 (`A.5.24–A.5.28`, `A.8.15–A.8.17`)**, **Art. 25 del D.Lgs. 138/2024** e **Determinazione ACN 379907/2025 (Allegati 1 e 3)**.

---

## 2. Perimetro di Applicazione (Scope)
* **Personale:** Tutto il personale aziendale (obbligo di segnalazione anomalie `A.6.8`), il Team IT/SysAdmin e il **Referente CSIRT** (e relativo sostituto).
* **Sistemi:** Tutti i sistemi informativi e di rete rilevanti censiti in `../03-registers/reg-01-critical-assets.csv` e monitorati tramite lo stack SIEM/Disponibilità (`monitoring-wazuh-zabbix.md`).
* **Terze Parti:** Fornitori ICT che rilevino o causino eventi di sicurezza sui sistemi dell'organizzazione.

---

## 3. Regole e Requisiti Operativi

### 3.1 Rilevamento Continuo, Logging e Sincronizzazione (`DE.CM-01`, `PR.PS-04`)
* **Logging Centralizzato (`A.8.15`):** Tutti i sistemi rilevanti, i firewall e gli accessi remoti/privilegiati devono inviare i log in tempo reale al SIEM centralizzato (Wazuh) con conservazione sicura e protetta da alterazioni.
* **Sincronizzazione Oraria (`A.8.17`):** Tutti gli host e gli apparati di rete devono essere sincronizzati sulla medesima fonte NTP interna per garantire la coerenza cronologica delle evidenze forensi.
* **Livelli di Servizio (`DE.CM-01`):** Zabbix monitora la disponibilità e le soglie di servizio (SL) dei sistemi critici per identificare oggettivamente le interruzioni significative (`IS-3`).

### 3.2 Segnalazione Interna e Triage (`A.6.8`, `RS.MA-01`)
* **Segnalazione Immediata:** Qualsiasi dipendente che sospetti phishing, malware, perdita di dispositivi o comportamenti anomali deve segnalarlo immediatamente al canale interno IT / Referente CSIRT senza tentare interventi autonomi che possano alterare le prove.
* **Classificazione Allegato 3:** Il Referente CSIRT, supportato dal SysAdmin, verifica se l'evento rientra in una delle 3 fattispecie di incidente significativo per i Soggetti Importanti (`../05-nis2-italy-overlay/acn-significant-incidents-all3.md`):
  * **`IS-1`** — Perdita di riservatezza, **verso l'esterno**, di dati digitali di proprietà o sotto il controllo del soggetto.
  * **`IS-2`** — Perdita di integrità, **con impatto verso l'esterno**, di dati digitali o sistemi.
  * **`IS-3`** — Perdita di disponibilità oltre le soglie/SLA definiti.

### 3.3 Notifiche Obbligatorie a CSIRT Italia (`RS.CO-02`, Art. 25)
Dal momento in cui l'organizzazione acquisisce consapevolezza dell'incidente significativo (**T0**), il Referente CSIRT rispetta tassativamente le seguenti scadenze sul portale CSIRT Italia (utilizzando `../05-nis2-italy-overlay/form-csirt-notification-draft.md`):
1. **Preallarme:** entro **24 ore** da T0.
2. **Notifica di incidente:** entro **72 ore** da T0 (valutazione iniziale gravità/impatto e IOC).
3. **Relazione finale:** entro **1 mese** dalla notifica di incidente *(o relazione sui progressi se l'incidente è ancora in corso)*.

* **Coordinamento GDPR (`A.5.34`):** Se l'incidente coinvolge dati personali (`IS-1` / `IS-2`), il Referente CSIRT attiva contestualmente il **DPO / Direzione** per la parallela valutazione di notifica al Garante Privacy entro **72 ore**.

### 3.4 Conservazione Evidenze e Post-Mortem (`A.5.27`, `A.5.28`)
* Durante il contenimento, i log originali e gli snapshot delle macchine compromesse devono essere preservati integri prima della bonifica.
* Ogni incidente significativo si conclude con un'analisi della causa radice (**Root Cause Analysis**) e l'aggiornamento del Registro dei Rischi (`reg-02-risk-register.csv`) e delle regole di rilevamento.

---

## 4. Ruoli e Responsabilità

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Referente CSIRT** *(e Sostituto)* | Coordina il triage, dichiara T0, gestisce le notifiche 24h/72h/1 mese verso CSIRT Italia e guida il post-mortem. |
| **System Administrator** | Esegue il contenimento tecnico, estrae log/IOC da Wazuh/firewall e ripristina i servizi da backup immutabili. |
| **Organo di Amministrazione** | Viene informato tempestivamente degli incidenti significativi e approva le azioni correttive post-incidente. |
| **DPO / Privacy** | Valuta e gestisce eventuali notifiche data breach al Garante Privacy (GDPR). |

---

## 5. Eccezioni e Gestione del Rischio
Non sono ammesse deroghe alle tempistiche di notifica previste dall'Art. 25 del D.Lgs. 138/2024. In caso di dubbio sulla significatività di un evento critico, prevale il principio prudenziale di invio del Preallarme entro 24 ore.

---

## 6. Conformità ed Evidenze di Audit
- [ ] Registro interno degli incidenti di sicurezza e ricevute di protocollo CSIRT Italia (`RS.CO-02`).
- [ ] Evidenza di copertura agent Wazuh/Zabbix e retention dei log (`PR.PS-04`, `DE.CM-01`).
- [ ] Report di Root Cause Analysis (RCA) e azioni correttive chiuse a seguito di incidenti o simulazioni (`A.5.27`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
