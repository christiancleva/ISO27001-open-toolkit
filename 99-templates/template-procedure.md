---
id: PROC-XX
title: "[Titolo della Procedura Operativa]"
version: "1.0.0"
status: draft # draft | in_review | approved | deprecated
owner: "[Owner — es. System Administrator / CSIRT Referent]"
review_cycle: annual
last_updated: YYYY-MM-DD
iso_27001_2022:
  - A.5.37
  - "[A.X.Y]"
nis2_relevant: true # true | false
nis2_ref:
  - "D.Lgs. 138/2024 Art. 24.2.[x]" # o Art. 25 se procedura di notifica
  - "Determinazione ACN 379907/2025 - Allegato 1 ([es. RS.MA-01, RC.RP-01])"
related_docs:
  - "../01-policies/[pol-xx-nome.md]"
  - "../03-registers/[reg-xx-nome.csv]"
technical_bridge:
  - "../04-technical-bridge/[guida-tecnica.md]"
---

# [PROC-XX] — [Titolo della Procedura Operativa]

## 1. Scopo e Condizioni di Attivazione (Trigger)
* **Scopo:** `[Descrivere il risultato operativo atteso al termine della procedura.]`
* **Frequenza / Trigger:** `[es. Trimestrale | Ad ogni nuovo fornitore | Su alert critico Wazuh/Zabbix]`
* **SLA / Tempistiche critiche:** `[es. Triage entro 2h; Preallarme CSIRT entro 24h da T0 (Art. 25 D.Lgs. 138/2024)]`

---

## 2. Prerequisiti, Ruoli e Strumenti
* **Esecutore (`R`):** `[es. System Administrator]`
* **Responsabile / Approvatore (`A`):** `[es. Referente CSIRT / IT Manager]`
* **Strumenti e Accessi richiesti:**
  * `[es. Accesso admin con MFA a Proxmox VE / PBS / Veeam]`
  * `[es. Dashboard Wazuh / Zabbix / Portale CSIRT Italia]`
* **Moduli / Registri collegati:** `[es. ../05-nis2-italy-overlay/form-csirt-notification-draft.md]`

---

## 3. Flusso Operativo

```mermaid
flowchart LR
    A[1. Trigger / Avvio] --> B[2. Verifica / Esecuzione]
    B --> C{Esito OK?}
    C -->|Sì| D[3. Registrazione Evidenza]
    C -->|No| E[4. Escalation / Azione Correttiva]
    E --> D
```

### Fase 1 — [Preparazione / Verifica Iniziale]
1. `[Passo operativo concreto 1]`
2. `[Passo operativo concreto 2]`

### Fase 2 — [Esecuzione Operativa]
1. `[Passo operativo concreto 3]`
2. `[Passo operativo concreto 4]`

### Fase 3 — [Verifica Finale e Chiusura]
1. `[Controllo di buon esito — es. verifica integrità servizio, RTO/RPO, chiusura ticket]`
2. `[Aggiornamento registro o invio report all'Owner]`

---

## 4. Gestione Anomalie ed Escalation
In caso di esito negativo, blocco tecnico o sospetto incidente di sicurezza:
* **Anomalia operativa minore:** Aprire una Non Conformità / azione correttiva e ripianificare la verifica entro `[X]` giorni.
* **Sospetto incidente significativo (`IS-1`, `IS-2`, `IS-3`):** Interrompere la procedura ordinaria, preservare i log e attivare immediatamente `proc-01-csirt-incident-workflow.md` e `../05-nis2-italy-overlay/acn-significant-incidents-all3.md`.

---

## 5. Registro Evidenze di Esecuzione (Audit Trail)
Compilare o allegare il log esportato ad ogni esecuzione della procedura per dimostrare l'effettiva applicazione in sede di audit ISO 27001 / ACN:

| Data | Esecutore | Target / Oggetto | Esito (`PASS` / `FAIL`) | Note / Link Evidenza (Ticket, Screenshot, Report) |
| :--- | :--- | :--- | :---: | :--- |
| `YYYY-MM-DD` | `[Nome]` | `[es. VM File Server / Fornitore X]` | `PASS` | `[Rif. archivio interno / Ticket #]` |

---

## 6. Storico Revisioni

| Versione | Data | Autore | Modifiche |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `YYYY-MM-DD` | `[Nome / Ruolo]` | Prima emissione |
