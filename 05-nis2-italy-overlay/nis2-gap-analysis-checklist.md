---
id: NIS2-OVL-01
title: Checklist Gap Analysis NIS2 (ACN Allegato 1 — 37 Misure)
version: "1.0.0"
status: draft
owner: CSIRT Referent / IT Manager
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - A.5.35
  - A.5.36
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 23, Art. 24"
  - "Determinazione ACN 379907/2025 - Allegato 1 (Soggetti Importanti: 37 misure)"
related_docs:
  - "../00-isms-core/soa-iso27001-nis2.csv"
  - "acn-obligations-calendar.md"
  - "acn-significant-incidents-all3.md"
---

# Checklist Gap Analysis NIS2 — Soggetti Importanti (ACN Allegato 1)

Questa checklist permette di eseguire una verifica operativa rapida sullo stato di conformità rispetto alle **37 misure di sicurezza di base** previste dall'**Allegato 1 della Determinazione ACN 379907/2025** (applicabile dal 15 gennaio 2026).

> **Nota di perimetro:** Sono intenzionalmente escluse le 6 misure riservate esclusivamente ai **Soggetti Essenziali** (Allegato 2): `ID.AM-03`, `PR.AT-02`, `PR.IR-03`, `PR.PS-01`, `PR.PS-03` e `RC.CO-03`.

**Legenda Stato:**
- `[ ]` Non implementata / Gap aperto
- `[x]` Implementata con evidenza documentale/tecnica verificabile

---

## 1. Governo — GV (11 misure)

### Contesto Organizzativo (`GV.OC`)
- [ ] **`GV.OC-04`** — Identificazione e documentazione dei servizi, delle attività e dei **sistemi informativi e di rete rilevanti** *(Rif: `00-isms-core/isms-scope.md`, `03-registers/reg-01-critical-assets.csv`)*.

### Strategia di Gestione del Rischio (`GV.RM`)
- [ ] **`GV.RM-03`** — Definizione, attuazione e documentazione di un **piano di gestione dei rischi** per la sicurezza informatica *(Rif: `01-policies/pol-01-information-security.md`, `03-registers/reg-02-risk-register.csv`)*.

### Ruoli, Responsabilità e Poteri (`GV.RR`)
- [ ] **`GV.RR-02`** — Definizione formale dell'organizzazione per la sicurezza informatica, ruoli e responsabilità (approvati dall'Organo di Amministrazione), inclusi Punto di Contatto e Referente CSIRT *(Rif: `00-isms-core/raci-governance-matrix.md`)*.
- [ ] **`GV.RR-04`** — Misure di affidabilità delle risorse umane (clausole di riservatezza/sicurezza nei contratti, gestione cessazioni e modifiche di ruolo) *(Rif: `01-policies/pol-01-information-security.md`, `pol-02-access-control-and-iam.md`)*.

### Politiche (`GV.PO`)
- [ ] **`GV.PO-01`** — Adozione e documentazione delle **politiche di sicurezza informatica** su tutti gli ambiti richiesti, approvate dall'Organo di Amministrazione *(Rif: `01-policies/` — tutte le 6 policy core)*.
- [ ] **`GV.PO-02`** — Riesame periodico (almeno **annuale**) e aggiornamento delle politiche di sicurezza informatica a fronte di incidenti o cambi organizzativi *(Rif: `acn-obligations-calendar.md`)*.

### Gestione del Rischio nella Catena di Approvvigionamento (`GV.SC`)
- [ ] **`GV.SC-01`** — Coinvolgimento della funzione sicurezza fin dalla progettazione/acquisizione per le forniture ICT con potenziali impatti sulla sicurezza *(Rif: `01-policies/pol-06-supply-chain-security.md`)*.
- [ ] **`GV.SC-02`** — Definizione e comunicazione dei ruoli e delle responsabilità di sicurezza assegnati al personale di terze parti/fornitori *(Rif: `02-procedures/proc-03-supplier-security-onboarding.md`)*.
- [ ] **`GV.SC-04`** — Mantenimento di un **inventario aggiornato dei fornitori** di prodotti e servizi ICT rilevanti *(Rif: `03-registers/reg-03-suppliers-inventory.csv`)*.
- [ ] **`GV.SC-05`** — Inserimento di requisiti di sicurezza informatica basati sul rischio nei bandi, nelle offerte e nei **contratti con i fornitori** *(Rif: `01-policies/pol-06-supply-chain-security.md`)*.
- [ ] **`GV.SC-07`** — Valutazione e documentazione del rischio cyber associato alle forniture rilevanti e monitoraggio periodico *(Rif: `03-registers/reg-03-suppliers-inventory.csv`, `02-procedures/proc-03-supplier-security-onboarding.md`)*.

---

## 2. Identificazione — ID (9 misure)

### Gestione degli Asset (`ID.AM`)
- [ ] **`ID.AM-01`** — Inventario aggiornato dell'**hardware** (server, apparati di rete, endpoint, dispositivi mobili/OT) gestito dall'organizzazione *(Rif: `03-registers/reg-01-critical-assets.csv`)*.
- [ ] **`ID.AM-02`** — Inventario aggiornato del **software**, dei sistemi operativi e delle applicazioni installate sui sistemi rilevanti *(Rif: `03-registers/reg-01-critical-assets.csv`, `04-technical-bridge/monitoring-wazuh-zabbix.md`)*.
- [ ] **`ID.AM-04`** — Inventario aggiornato dei **servizi esterni e cloud** utilizzati dall'organizzazione *(Rif: `03-registers/reg-03-suppliers-inventory.csv`)*.

### Valutazione del Rischio (`ID.RA`)
- [ ] **`ID.RA-01`** — Identificazione e documentazione delle **vulnerabilità tecniche** tramite scansioni periodiche (es. OpenVAS) e verifiche sui sistemi rilevanti *(Rif: `01-policies/pol-05-vulnerability-and-patching.md`)*.
- [ ] **`ID.RA-05`** — Valutazione periodica del rischio (almeno **biennale** o a fronte di cambiamenti significativi) approvata dall'Organo di Amministrazione *(Rif: `03-registers/reg-02-risk-register.csv`)*.
- [ ] **`ID.RA-06`** — Definizione e approvazione del **piano di trattamento del rischio** con priorità, owner e scadenze *(Rif: `03-registers/reg-02-risk-register.csv`)*.
- [ ] **`ID.RA-08`** — Monitoraggio continuo dei canali **CSIRT Italia** (e CERT/ISAC di settore) e piano documentato di gestione delle vulnerabilità *(Rif: `01-policies/pol-05-vulnerability-and-patching.md`)*.

### Miglioramento (`ID.IM`)
- [ ] **`ID.IM-01`** — Piano di adeguamento approvato dagli organi direttivi e relazioni periodiche sullo stato di attuazione delle misure *(Rif: `acn-obligations-calendar.md`, `00-isms-core/soa-iso27001-nis2.csv`)*.
- [ ] **`ID.IM-04`** — Definizione, approvazione e mantenimento dei **piani di continuità operativa (BCP), Disaster Recovery (DRP) e gestione delle crisi** per i sistemi rilevanti *(Rif: `01-policies/pol-03-backup-and-business-continuity.md`)*.

---

## 3. Protezione — PR (12 misure)

### Identità, Autenticazione e Controllo Accessi (`PR.AA`)
- [ ] **`PR.AA-01`** — Gestione del ciclo di vita di identità e credenziali (utenze individuali, censite, approvate; separazione tra account standard e **account amministrativi**) *(Rif: `01-policies/pol-02-access-control-and-iam.md`, `04-technical-bridge/hardening-linux-and-ad.md`)*.
- [ ] **`PR.AA-03`** — Autenticazione sicura e adozione di **MFA (autenticazione a più fattori)** su accessi remoti, privilegiati e sistemi rilevanti *(Rif: `01-policies/pol-02-access-control-and-iam.md`)*.
- [ ] **`PR.AA-05`** — Controllo degli accessi basato sul **minimo privilegio (least privilege)** e revisione periodica delle autorizzazioni *(Rif: `01-policies/pol-02-access-control-and-iam.md`, `04-technical-bridge/hardening-linux-and-ad.md`)*.
- [ ] **`PR.AA-06`** — Controllo e protezione dell'**accesso fisico** a sale server, armadi rack e locali che ospitano sistemi rilevanti *(Rif: `01-policies/pol-01-information-security.md`)*.

### Consapevolezza e Formazione (`PR.AT`)
- [ ] **`PR.AT-01`** — Programma periodico di **formazione e awareness** sulla cybersecurity per tutto il personale (e formazione obbligatoria dell'Organo di Amministrazione ex Art. 23) con registro presenze *(Rif: `acn-obligations-calendar.md`)*.

### Sicurezza dei Dati (`PR.DS`)
- [ ] **`PR.DS-01`** — Protezione di riservatezza, integrità e disponibilità dei **dati a riposo (data-at-rest)** tramite cifratura e controlli adeguati al rischio *(Rif: `04-technical-bridge/hardening-linux-and-ad.md`)*.
- [ ] **`PR.DS-02`** — Protezione dei **dati in transito (data-in-transit)** tramite protocolli cifrati sicuri (TLS 1.2+/1.3, VPN moderne) *(Rif: `04-technical-bridge/network-segmentation-firewall.md`)*.
- [ ] **`PR.DS-11`** — **Backup periodici** di dati e configurazioni dei sistemi rilevanti, comprensivi di **copie offline / immutabili** *(Rif: `01-policies/pol-03-backup-and-business-continuity.md`, `04-technical-bridge/immutable-backup-proxmox-pbs.md`)*.

### Sicurezza delle Piattaforme (`PR.PS`)
- [ ] **`PR.PS-02`** — Utilizzo esclusivo di software supportato con aggiornamenti di sicurezza disponibili e **patching tempestivo** senza ingiustificato ritardo *(Rif: `01-policies/pol-05-vulnerability-and-patching.md`)*.
- [ ] **`PR.PS-04`** — Generazione e conservazione sicura (preferibilmente centralizzata) dei **log di sicurezza**, inclusi accessi remoti e privilegiati *(Rif: `04-technical-bridge/monitoring-wazuh-zabbix.md`)*.
- [ ] **`PR.PS-06`** — Adozione di pratiche documentate di **sviluppo sicuro** (ove applicabile allo sviluppo interno o gestito) *(Rif: `01-policies/pol-05-vulnerability-and-patching.md`)*.

### Resilienza dell'Infrastruttura Tecnologica (`PR.IR`)
- [ ] **`PR.IR-01`** — Protezione e **segmentazione delle reti** (VLAN, firewall perimetrali/interni) e disciplina documentata degli accessi remoti sicuri *(Rif: `04-technical-bridge/network-segmentation-firewall.md`)*.

---

## 4. Rilevamento — DE (2 misure)

### Monitoraggio Continuo (`DE.CM`)
- [ ] **`DE.CM-01`** — Strumenti tecnici configurati e mantenuti per **rilevare tempestivamente gli incidenti significativi** e definizione documentata dei **livelli di servizio attesi (SL)** *(Rif: `04-technical-bridge/monitoring-wazuh-zabbix.md`, `acn-significant-incidents-all3.md`)*.
- [ ] **`DE.CM-09`** — Protezione di endpoint e server contro il **codice malevolo** (antimalware/EDR aggiornato e monitorato) *(Rif: `04-technical-bridge/monitoring-wazuh-zabbix.md`)*.

---

## 5. Risposta — RS (2 misure)

### Gestione degli Incidenti (`RS.MA`)
- [ ] **`RS.MA-01`** — Adozione e attuazione del **piano di gestione degli incidenti** con ruoli, procedure di triage, contenimento e conservazione evidenze *(Rif: `01-policies/pol-04-incident-management-csirt.md`, `02-procedures/proc-01-csirt-incident-workflow.md`)*.

### Comunicazione della Risposta agli Incidenti (`RS.CO`)
- [ ] **`RS.CO-02`** — Procedure operative per la **notifica obbligatoria degli incidenti significativi a CSIRT Italia** (24h / 72h / 1 mese) e comunicazioni verso stakeholder/utenti *(Rif: `form-csirt-notification-draft.md`, `acn-significant-incidents-all3.md`)*.

---

## 6. Ripristino — RC (1 misura)

### Esecuzione del Piano di Ripristino (`RC.RP`)
- [ ] **`RC.RP-01`** — Procedure documentate per il **ripristino del normale funzionamento** dei sistemi informativi e di rete a seguito di un incidente di sicurezza *(Rif: `01-policies/pol-03-backup-and-business-continuity.md`, `02-procedures/proc-02-backup-restore-testing.md`)*.

---

## Riepilogo Avanzamento

| Funzione | Misure Totali | Completate | Gap Aperti |
| :--- | :---: | :---: | :---: |
| **Governo (GV)** | 11 | `0` | `11` |
| **Identificazione (ID)** | 9 | `0` | `9` |
| **Protezione (PR)** | 12 | `0` | `12` |
| **Rilevamento (DE)** | 2 | `0` | `2` |
| **Risposta (RS)** | 2 | `0` | `2` |
| **Ripristino (RC)** | 1 | `0` | `1` |
| **TOTALE ALLEGATO 1** | **37** | **`0`** | **`37`** |
