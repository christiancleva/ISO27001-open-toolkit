---
id: TMPL-SUP-01
title: Questionario di Qualifica Sicurezza Fornitori ICT (Allegato a PROC-03)
version: "1.0.0"
status: draft
owner: IT Manager / System Administrator
last_updated: 2026-12-26
iso_27001_2022:
  - A.5.19
  - A.5.20
  - A.5.21
  - A.5.22
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 24.2.d"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.SC-04, GV.SC-07)"
related_docs:
  - "../01-policies/pol-06-supply-chain-security.md"
  - "../02-procedures/proc-03-supplier-security-onboarding.md"
  - "../03-registers/reg-03-suppliers-inventory.csv"
---

# Questionario di Qualifica Sicurezza Fornitori ICT

**Ragione Sociale Fornitore:** `[________________]` | **Servizio Fornito:** `[________________]`  
**Data Compilazione:** `YYYY-MM-DD` | **Referente Sicurezza / IT Fornitore:** `[Nome, Email, Telefono]`

> **Istruzioni:** Compilare per tutti i fornitori ICT critici o con accesso a sistemi/dati aziendali **privi di certificazione ISO/IEC 27001 o SOC 2 Type II** in corso di validità. Rispondere `Sì`, `No` o `Parziale` aggiungendo brevi note oggettive.

| # | Area | Domanda di Verifica | Risposta (`Sì`/`No`/`Parziale`) | Note / Evidenze |
| :---: | :--- | :--- | :---: | :--- |
| **1** | **Governance** | Esiste un referente formale per la sicurezza informatica e policy di sicurezza documentate? | | |
| **2** | **Personale** | Il personale che accede ai sistemi del cliente ha firmato accordi di riservatezza (NDA) e riceve formazione cyber annuale? | | |
| **3** | **IAM & MFA** | Tutti gli accessi remoti e amministrativi verso i vostri sistemi e quelli del cliente sono protetti da **autenticazione multi-fattore (MFA)**? | | |
| **4** | **Account Nominativi** | Utilizzate esclusivamente account nominativi (senza credenziali condivise tra tecnici) con revoca immediata in caso di cessazione? | | |
| **5** | **Endpoint** | Le postazioni usate dai tecnici per la manutenzione dispongono di cifratura disco completa e antimalware/EDR aggiornato? | | |
| **6** | **Patching** | Applicate regolarmente aggiornamenti di sicurezza ai sistemi/software forniti o gestiti (entro 72h–7gg per vulnerabilità critiche)? | | |
| **7** | **Crittografia** | I dati del cliente sono cifrati in transito (TLS 1.2+/VPN cifrata) e, se ospitati presso di voi, anche a riposo (AES-256)? | | |
| **8** | **Backup & DR** | Se ospitate dati/servizi del cliente, eseguite backup cifrati, immutabili/off-site e testati periodicamente? | | |
| **9** | **Logging** | Registrate gli accessi amministrativi e gli eventi di sicurezza per almeno 6 mesi con protezione da manomissione? | | |
| **10** | **Incidenti (NIS2)** | Siete in grado di notificare incidenti di sicurezza che impattino i nostri sistemi/dati **entro 12 ore** (per consentirci la notifica CSIRT 24h)? | | |
| **11** | **GDPR & Dati** | Se trattate dati personali, è previsto un **DPA (Art. 28 GDPR)** e i dati risiedono esclusivamente nello Spazio Economico Europeo (SEE)? | | |
| **12** | **Sub-fornitori** | Dichiarate preventivamente eventuali sub-fornitori (sub-processor) coinvolti nell'erogazione del servizio? | | |
| **13** | **Sviluppo Sicuro** | *(Se applicabile)* Il software sviluppato/fornito è sottoposto a controlli di sicurezza e non utilizza componenti End-of-Life (EOL)? | | |
| **14** | **Offboarding** | Alla cessazione del contratto garantite la restituzione e la cancellazione sicura certificata di tutti i dati del cliente? | | |

---

### Esito Valutazione Interna (`PROC-03`)
* **Esito:** `[ ] Approvato` | `[ ] Approvato con Riserve / Azioni Compensative` | `[ ] Non Approvato`
* **Note / Controlli Compensativi Richiesti:** `[es. Accesso VPN abilitato solo su richiesta via ticket in VLAN 98]`
* **Valutato da (IT Manager / SysAdmin):** `___________________________` | **Data:** `YYYY-MM-DD`
