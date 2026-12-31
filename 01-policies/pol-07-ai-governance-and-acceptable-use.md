---
id: POL-07
title: Politica per la Governance e l'Uso Sicuro dell'Intelligenza Artificiale (IA)
version: "1.0.0"
status: draft
owner: IT Manager / CISO / DPO
review_cycle: annual
last_updated: 2026-12-31
iso_27001_2022:
  - A.5.10
  - A.5.12
  - A.5.23
  - A.5.31
  - A.5.32
  - A.5.34
  - A.6.3
  - A.8.12
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 24.2.a, Art. 24.2.d, Art. 24.2.g"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.PO-01, GV.SC-01, ID.AM-04, PR.AT-01, PR.DS-01)"
related_docs:
  - pol-00-acceptable-use-employees.md
  - pol-01-information-security.md
  - pol-06-supply-chain-security.md
  - ../02-procedures/proc-01-csirt-incident-workflow.md
  - ../02-procedures/proc-03-supplier-security-onboarding.md
  - ../03-registers/reg-02-risk-register.csv
  - ../03-registers/reg-03-suppliers-inventory.csv
  - ../03-registers/reg-06-training-awareness.csv
technical_bridge:
  - ../04-technical-bridge/network-segmentation-firewall.md
  - ../04-technical-bridge/hardening-linux-and-ad.md
---

# [POL-07] - Politica per la Governance e l'Uso Sicuro dell'Intelligenza Artificiale (IA)

## 1. Scopo, Obiettivi e Quadro Normativo
Stabilire regole chiare, verificabili e sostenibili per l'adozione, la valutazione e l'utilizzo sicuro di sistemi di **Intelligenza Artificiale (IA)** — inclusa l'IA Generativa (LLM, assistenti di scrittura, *copilot* di codice, agenti automatizzati) — prevenendo la fuga di dati aziendali (*Shadow AI*), violazioni privacy, rischi di proprietà intellettuale e decisioni automatizzate prive di controllo umano.

La presente politica allinea `[Nome Azienda]` a:
* **ISO/IEC 27001:2022:** `A.5.10`, `A.5.12`, `A.5.23`, `A.5.31`, `A.5.32`, `A.5.34`, `A.6.3`, `A.8.12`.
* **NIS2 Italia (`D.Lgs. 138/2024` / `ACN Det. 379907/2025`):** `GV.PO-01`, `GV.SC-01`, `ID.AM-04`, `PR.AT-01`, `PR.DS-01`.
* **EU AI Act (`Regolamento (UE) 2024/1689` e `Regolamento (UE) 2026/1744`):** Art. 4 (*Alfabetizzazione in materia di IA*), Art. 5 (*Pratiche di IA vietate*) e Art. 50 (*Obblighi di trasparenza*).
* **Normativa Italiana IA e Privacy:** **Legge 23 settembre 2025, n. 132** (disposizioni nazionali su IA, trasparenza verso i lavoratori e proprietà intellettuale), **Regolamento (UE) 2016/679 (GDPR)** e **Art. 4 Legge 300/1970 (Statuto dei Lavoratori)**.

---

## 2. Perimetro di Applicazione (Scope)
La politica si applica a:
* **Soggetti:** Tutti i dipendenti, collaboratori, amministratori, stagisti e consulenti esterni che operano su sistemi o dati di `[Nome Azienda]`.
* **Strumenti:** Piattaforme SaaS di IA generativa (es. ChatGPT, Claude, Gemini, Microsoft 365 Copilot, GitHub Copilot), API LLM, estensioni browser/IDE con funzionalità IA, modelli eseguiti *on-premise* e funzionalità IA integrate in gestionali/ERP/CRM di terze parti.

---

## 3. Regole e Requisiti Operativi

### 3.1 Matrice Semaforo per i Dati nei Prompt (`A.5.12`, `A.5.34`, `A.8.12`)
In coerenza con la classificazione delle informazioni definita in [`pol-01-information-security.md`](pol-01-information-security.md), l'inserimento di dati in sistemi IA segue rigidamente la seguente matrice:

| Livello | Tipologia di Dati | Strumenti IA Pubblici / Gratuiti | Strumenti IA Aziendali Approvati (Enterprise / On-Premise) |
| :--- | :--- | :--- | :--- |
| 🟢 **VERDE (Pubblico)** | Informazioni già pubbliche, bozze generiche prive di riferimenti aziendali, richieste tecniche/normative astratte | **Consentito** (solo per consultazione generica, senza account aziendale se non autorizzato) | **Consentito** |
| 🟡 **GIALLO (Uso Interno)** | Procedure generiche, testi marketing in bozza, dati aggregati o **preventivamente anonimizzati** (senza nomi di clienti, P.IVA o dati personali) | **Vietato** | **Consentito** esclusivamente su tenant aziendali con clausola contrattuale *Zero Data Retention / No Model Training* |
| 🔴 **ROSSO (Riservato / PII / Segreti)** | Dati personali (GDPR), dati sanitari/HR, contratti e offerte commerciali, bilanci, **credenziali/API key/token**, configurazioni firewall/rete, codice sorgente proprietario | **ASSOLUTAMENTE VIETATO** | **Vietato per default** — ammesso solo su istanze *on-premise* isolate o tenant Enterprise espressamente validati da CISO e DPO (con DPA e DPIA ove richiesta) |

### 3.2 Strumenti Approvati, Censimento e Divieto di Shadow AI (`GV.SC-01`, `ID.AM-04`, `A.5.23`)
* **Divieto di Shadow AI:** È vietato utilizzare account personali, piani gratuiti o estensioni IA non autorizzate per attività lavorative, nonché collegare plugin o app OAuth di terze parti a Microsoft 365 / Google Workspace senza previa approvazione IT.
* **Onboarding e Qualifica Fornitori IA:** Prima di adottare qualsiasi nuovo servizio o funzionalità IA (inclusi *add-on* di fornitori esistenti), l'IT Manager / CISO e il DPO valutano il servizio tramite [`../02-procedures/proc-03-supplier-security-onboarding.md`](../02-procedures/proc-03-supplier-security-onboarding.md), verificando:
  1. **No Training sui Dati Aziendali:** Esplicito *opt-out* contrattuale dall'addestramento dei modelli sui prompt e sugli output aziendali.
  2. **Residenza Dati e GDPR:** Presenza di Data Processing Agreement (Art. 28 GDPR), localizzazione UE/SEE o garanzie adeguate sui trasferimenti extra-UE.
  3. **Sicurezza degli Accessi:** Supporto SSO/SAML e MFA aziendale, audit log e segregazione del tenant.
* **Registro Fornitori:** Tutti i servizi IA approvati sono censiti in [`../03-registers/reg-03-suppliers-inventory.csv`](../03-registers/reg-03-suppliers-inventory.csv) (`ID.AM-04`) e comunicati periodicamente al personale.

### 3.3 Pratiche Vietate, Trasparenza, Revisione Umana e Proprietà Intellettuale (`A.5.31`, `A.5.32`)
* **Pratiche Vietate (Art. 5 EU AI Act):** È severamente vietato adottare o testare sistemi IA che rientrino nelle pratiche proibite dal Regolamento (UE) 2024/1689, inclusi sistemi di riconoscimento delle emozioni sul luogo di lavoro, *social scoring* o sorveglianza biometrica non consentita.
* **Decisioni Automatizzate e Lavoratori (Art. 22 GDPR, Art. 4 L. 300/1970, L. 132/2025):** Nessuna decisione con effetti giuridici o significativi su dipendenti, candidati (es. selezione HR) o clienti può essere assunta in modo esclusivamente automatizzato. L'eventuale impiego di strumenti IA che incidano sull'organizzazione del lavoro è oggetto di preventiva informativa ai lavoratori.
* **Supervisione Umana (*Human-in-the-Loop*):** Ogni output generato da IA (testi contrattuali, report tecnici, query, codice sorgente, email verso clienti o autorità) deve essere **verificato e validato da una persona competente** prima dell'uso. La responsabilità finale resta sempre in capo all'operatore umano.
* **Trasparenza (Art. 50 EU AI Act):** Ove l'azienda esponga chatbot o contenuti sintetici (audio, immagini, video) verso utenti esterni o clienti, deve essere fornita chiara informativa che l'interazione o il contenuto è generato/assistito da IA.
* **Proprietà Intellettuale e Codice (`A.5.32`):** Il codice sorgente o i contenuti generati tramite IA devono essere verificati rispetto a possibili violazioni di copyright o licenze open-source incompatibili; è vietato incollare codice proprietario o di terzi vincolato da NDA in servizi IA esterni non approvati.

### 3.4 Alfabetizzazione IA (*AI Literacy* — Art. 4 EU AI Act, `A.6.3`, `PR.AT-01`)
* In adempimento all'**Art. 4 del Regolamento (UE) 2024/1689** (come precisato dal Reg. UE 2026/1744), `[Nome Azienda]` eroga e documenta sessioni periodiche di alfabetizzazione IA proporzionate al ruolo (personale amministrativo/commerciale, tecnici IT/sviluppatori, Management), coprendo rischi di *prompt injection*, *allucinazioni*, fuga di dati, limiti normativi e uso corretto della Matrice Semaforo.
* La partecipazione è registrata in [`../03-registers/reg-06-training-awareness.csv`](../03-registers/reg-06-training-awareness.csv) come evidenza di conformità per audit ISO 27001, NIS2 (`PR.AT-01`) e autorità di vigilanza AI Act.

### 3.5 Controlli Tecnici e Segnalazione Incidenti (`A.8.12`, `RS.MA-01`)
* **Misure Tecniche Preventivo-Rilevative:** Il Team IT applica controlli proporzionati per ridurre il rischio di *Shadow AI*:
  * Blocco o monitoraggio DNS/Web Filtering delle piattaforme IA non autorizzate sul firewall perimetrale ([`../04-technical-bridge/network-segmentation-firewall.md`](../04-technical-bridge/network-segmentation-firewall.md)).
  * Disabilitazione del consenso utente autonomo alle app OAuth di terze parti su Microsoft 365 / Entra ID e restrizioni browser/estensioni via GPO ([`../04-technical-bridge/hardening-linux-and-ad.md`](../04-technical-bridge/hardening-linux-and-ad.md)).
* **Gestione Incidenti IA / Data Leakage:** L'inserimento accidentale di dati 🔴 **Rossi** (PII, segreti, credenziali, documenti riservati) in uno strumento IA pubblico o non approvato costituisce un **incidente di sicurezza** e deve essere segnalato immediatamente al Referente CSIRT secondo [`../02-procedures/proc-01-csirt-incident-workflow.md`](../02-procedures/proc-01-csirt-incident-workflow.md) per valutare:
  1. Rotazione immediata di eventuali credenziali o API key esposte.
  2. Valutazione di potenziale *Data Breach* (**Art. 33–34 GDPR**, entro 72 ore al Garante Privacy) e di incidente significativo NIS2 (`IS-1` perdita di riservatezza).

---

## 4. Ruoli e Responsabilità

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva la policy, autorizza il budget per strumenti IA Enterprise conformi e valida eventuali rischi residui. |
| **IT Manager / CISO** | Valuta e censisce i servizi IA approvati (`reg-03`), implementa i controlli tecnici anti-Shadow AI (firewall/DNS/OAuth) e coordina la formazione tecnica. |
| **DPO / Referente Privacy** | Valuta i profili GDPR (DPA, DPIA, Art. 22) e i profili AI Act (Art. 5, Art. 50, trasparenza) prima dell'adozione di nuovi strumenti IA. |
| **HR** | Coordina la distribuzione di `POL-00` (con rinvio a `POL-07`) e traccia la formazione *AI Literacy* in `reg-06-training-awareness.csv`. |
| **Dipendenti e Collaboratori** | Rispettano la Matrice Semaforo, usano solo strumenti approvati, verificano gli output IA e segnalano subito eventuali errori o fughe di dati. |

---

## 5. Eccezioni e Gestione del Rischio
Qualsiasi richiesta di sperimentazione (*PoC*) o utilizzo di strumenti IA non presenti nell'elenco aziendale approvato deve essere autorizzata preventivamente per iscritto da IT Manager / CISO e DPO, utilizzando esclusivamente dati sintetici o anonimizzati e registrando l'eventuale rischio residuo in [`../03-registers/reg-02-risk-register.csv`](../03-registers/reg-02-risk-register.csv).

---

## 6. Conformità ed Evidenze di Audit
- [ ] Elenco degli strumenti IA approvati censito in `03-registers/reg-03-suppliers-inventory.csv` con verifica clausola *No Model Training* e DPA (`GV.SC-01`, `ID.AM-04`, `A.5.23`).
- [ ] Evidenza di erogazione formazione *AI Literacy* (Art. 4 EU AI Act) registrata in `03-registers/reg-06-training-awareness.csv` (`A.6.3`, `PR.AT-01`).
- [ ] Configurazione controlli anti-Shadow AI su firewall/DNS e consenso OAuth Microsoft 365 (`A.8.12`, `PR.DS-01`).
- [ ] Presa visione del Regolamento Dipendenti [`pol-00-acceptable-use-employees.md`](pol-00-acceptable-use-employees.md) contenente il rinvio a `POL-07` (`A.5.10`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-31` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione (allineamento EU AI Act Reg. UE 2024/1689 + Reg. UE 2026/1744, L. 132/2025, ISO 27001:2022, NIS2 e GDPR) |
