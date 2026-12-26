---
id: PROC-03
title: Procedura di Valutazione, Onboarding e Controllo Accessi Fornitori ICT
version: 1.0.0
status: draft
owner: IT Manager / System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.19
  - A.5.20
  - A.5.21
  - A.5.22
  - A.5.23
  - A.5.37
  - A.6.6
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.d
  - Determinazione ACN 379907/2025 - Allegato 1 (GV.SC-01, GV.SC-02, GV.SC-04, GV.SC-05, GV.SC-07, ID.AM-04)
related_docs:
  - ../01-policies/pol-06-supply-chain-security.md
  - ../03-registers/reg-03-suppliers-inventory.csv
  - ../03-registers/reg-02-risk-register.csv
  - ../05-nis2-italy-overlay/acn-obligations-calendar.md
  - ../99-templates/template-supplier-security-questionnaire.md
technical_bridge:
  - ../04-technical-bridge/network-segmentation-firewall.md
---

# [PROC-03] — Valutazione, Onboarding e Gestione Accessi Fornitori ICT

## 1. Scopo e Condizioni di Attivazione (Trigger)
* **Scopo:** Assicurare che ogni nuovo fornitore ICT o servizio cloud/SaaS venga valutato sotto il profilo cyber **prima** della firma contrattuale e che eventuali accessi remoti siano configurati secondo il principio del minimo privilegio.
* **Frequenza / Trigger:**
  * **Pre-contrattuale:** Prima dell'acquisizione di qualsiasi nuovo fornitore ICT/cloud (`GV.SC-01`).
  * **Annuale:** Riesame dei fornitori critici prima dell'aggiornamento del **Portale ACN** (15 aprile – 31 maggio).
  * **Offboarding:** Immediatamente alla cessazione del contratto.

---

## 2. Prerequisiti, Ruoli e Strumenti
* **Esecutore (`R`):** IT Manager (valutazione/registro) + System Administrator (configurazione VPN/bastion)
* **Approvatore (`A`):** Organo di Amministrazione (per fornitori critici o eccezioni di rischio)
* **Registri Collegati:** `../03-registers/reg-03-suppliers-inventory.csv` e `../03-registers/reg-02-risk-register.csv`

---

## 3. Flusso Operativo

```mermaid
flowchart LR
    A[1. Richiesta Nuovo<br/>Fornitore / Cloud] --> B[2. Classificazione Criticità<br/>& Assessment Sicurezza]
    B --> C[3. Verifica Clausole<br/>NDA & Notifica Incidenti]
    C --> D{Valutazione<br/>Positiva?}
    D -->|Sì| E[4. Censimento reg-03<br/>& Setup VPN/Bastion Isolato]
    D -->|No| F[Misure Compensative in reg-02<br/>o Scarto Fornitore]
```

### Fase 1 — Classificazione e Valutazione Sicurezza (`GV.SC-01`, `GV.SC-07`)
1. **Classificazione:** Determinare se il fornitore accede a sistemi rilevanti, tratta dati riservati o eroga servizi critici (`Critical` / `High` / `Medium` / `Low`).
2. **Raccolta Evidenze:** Per fornitori `Critical` o `High`:
   * Richiedere certificazioni valide (**ISO/IEC 27001**, **SOC 2 Type II**, qualifica ACN per servizi cloud).
   * In assenza di certificazioni, sottoporre un breve questionario di sicurezza (gestione patch, backup, MFA interna del fornitore, tempi di notifica incidenti).

### Fase 2 — Requisiti Contrattuali (`GV.SC-02`, `GV.SC-05`)
1. Verificare che il contratto o l'allegato tecnico includa:
   * Accordo di riservatezza (**NDA**) e nomina a Responsabile del Trattamento (DPA GDPR, se applicabile).
   * Definizione chiara dei ruoli e responsabilità di sicurezza del personale terzo (`GV.SC-02`).
   * **Clausola di notifica incidenti:** obbligo del fornitore di avvisare tempestivamente `[Nome Azienda]` (idealmente entro **12 ore**) in caso di incidente che impatti i servizi erogati, per consentire il rispetto della scadenza di 24 ore verso CSIRT Italia.

### Fase 3 — Censimento e Provisioning Tecnico (`GV.SC-04`, `network-segmentation-firewall.md`)
1. Censire il fornitore in `../03-registers/reg-03-suppliers-inventory.csv` valorizzando la colonna `compliance_scope` (`ISO+NIS2`, `Shared-NIS2` o `ISO-Only`) e `acn_portal_reported` (`Yes`/`No`).
2. Se è richiesto accesso remoto per manutenzione:
   * Creare un account nominale (o per tecnico autorizzato) con **MFA obbligatoria** su OpenVPN o bastion (es. Apache Guacamole).
   * Assegnare l'utenza alla subnet dedicata fornitori (`10.10.98.0/24`) con regola firewall limitata **esclusivamente all'IP e alla porta** del singolo server gestito.
   * **Lasciare l'account disabilitato per default**, abilitandolo solo per la durata della finestra di manutenzione concordata.

### Fase 4 — Riesame Annuale e Offboarding (`A.5.22`)
1. **Annualmente (entro aprile):** Verificare la validità delle certificazioni, i log degli accessi remoti e allineare l'elenco dei fornitori rilevanti da comunicare sul **Portale ACN** (`acn-obligations-calendar.md`).
2. **A fine contratto:** Revocare immediatamente certificati OpenVPN (CRL), chiavi WireGuard/API e account applicativi, aggiornando lo stato in `reg-03-suppliers-inventory.csv` su `terminated`.

---

## 4. Gestione Anomalie ed Escalation
* **Fornitore critico non conforme:** Se il fornitore è insostituibile ma non presenta certificazioni o clausole complete, documentare i controlli compensativi (es. accesso solo presidiato in condivisione schermo / registrazione sessione su bastion) in `reg-02-risk-register.csv` e richiedere approvazione scritta della Direzione.

---

## 5. Registro Evidenze di Esecuzione (Audit Trail)

| Data | Esecutore | Fornitore (`supplier_id`) | Tipo Attività (`Onboarding`/`Review`/`Offboarding`) | Esito (`PASS`/`FAIL`) | Note / Link Evidenza (Certificato, NDA, Ticket VPN) |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `YYYY-MM-DD` | `[Nome]` | `SUP-001` | `Onboarding` | `PASS` | `[Certificato ISO 27001 + NDA archiviati]` |

---

## 6. Storico Revisioni

| Versione | Data | Autore | Modifiche |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | Prima emissione |
