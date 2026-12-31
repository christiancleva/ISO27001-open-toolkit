---
id: PROC-01
title: Procedura Operativa di Gestione Incidenti e Notifica CSIRT Italia (24h/72h/1 mese)
version: 1.0.0
status: draft
owner: CSIRT Referent / System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.5
  - A.5.24
  - A.5.25
  - A.5.26
  - A.5.27
  - A.5.28
  - A.5.37
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.b, Art. 25
  - Determinazione ACN 379907/2025 - Allegato 1 (DE.CM-01, RS.MA-01, RS.CO-02, PR.PS-04)
  - Determinazione ACN 379907/2025 - Allegato 3 (IS-1, IS-2, IS-3)
related_docs:
  - ../01-policies/pol-04-incident-management-csirt.md
  - ../05-nis2-italy-overlay/acn-significant-incidents-all3.md
  - ../05-nis2-italy-overlay/form-csirt-notification-draft.md
  - ../00-isms-core/raci-governance-matrix.md
  - ../03-registers/reg-04-security-incidents.csv
technical_bridge:
  - ../04-technical-bridge/monitoring-wazuh-zabbix.md
  - ../04-technical-bridge/network-segmentation-firewall.md
---

# [PROC-01] — Gestione Incidenti di Sicurezza e Notifica CSIRT Italia

## 1. Scopo e Condizioni di Attivazione (Trigger)
* **Scopo:** Standardizzare le azioni di triage, contenimento tecnico, preservazione delle evidenze e notifica obbligatoria a **CSIRT Italia** al verificarsi di un incidente di sicurezza.
* **Frequenza / Trigger:** Attivata immediatamente su alert critico da **Wazuh / Zabbix / Suricata**, segnalazione dipendente (`POL-00` / `POL-07` in caso di data leak su strumenti IA) o comunicazione di incidente da parte di un fornitore ICT (`POL-06`).
* **SLA / Tempistiche Critiche (Art. 25 D.Lgs. 138/2024):**
  * **Triage iniziale:** entro **2 ore** dalla rilevazione.
  * **Preallarme CSIRT Italia:** entro **24 ore** da **T0** *(momento di acquisizione consapevolezza dell'incidente significativo)*.
  * **Notifica di incidente:** entro **72 ore** da **T0** *(+ eventuale notifica Garante Privacy GDPR se coinvolti dati personali)*.
  * **Relazione finale:** entro **1 mese** dalla notifica di incidente.

---

## 2. Prerequisiti, Ruoli e Strumenti
* **Esecutore Tecnico (`R`):** System Administrator
* **Responsabile Notifica (`A/R`):** Referente CSIRT *(o Sostituto nominato sul Portale ACN)*
* **Supporto:** Organo di Amministrazione (informato), DPO (se data breach GDPR)
* **Strumenti e Moduli:**
  * Console **Wazuh** (SIEM/FIM), **Zabbix** (SLA/Disponibilità) e **pfSense/OPNsense** (blocchi/log)
  * Matrice di classificazione: `../05-nis2-italy-overlay/acn-significant-incidents-all3.md`
  * Modulo di raccolta dati: `../05-nis2-italy-overlay/form-csirt-notification-draft.md`
  * Accesso SPID/CIE/credenziali al **Portale CSIRT Italia**

---

## 3. Flusso Operativo

```mermaid
flowchart LR
    A[1. Alert / Segnalazione] --> B[2. Triage & Verifica All. 3<br/>IS-1 / IS-2 / IS-3]
    B --> C{Incidente<br/>Significativo?}
    C -->|No| D[Gestione IT Interna<br/>& Chiusura Ticket]
    C -->|Sì: Fissa T0| E[3. Contenimento Tecnico<br/>& Preservazione Log]
    E --> F[4. Preallarme CSIRT<br/>Entro 24h da T0]
    F --> G[5. Notifica 72h<br/>+ Valutazione GDPR]
    G --> H[6. Ripristino &<br/>Relazione Finale 1 mese]
```

### Fase 1 — Triage e Dichiarazione T0 (Entro 2 ore)
1. **Verifica dell'alert:** Il SysAdmin verifica la veridicità dell'evento su Wazuh (FIM, log autenticazione, EDR), Zabbix (stato servizi `NIS2_Scope: Yes`) e firewall.
2. **Classificazione ACN Allegato 3:** Consultando `../05-nis2-italy-overlay/acn-significant-incidents-all3.md`, il Referente CSIRT valuta se l'evento integra `IS-1` (riservatezza), `IS-2` (integrità) o `IS-3` (disponibilità oltre SLA).
3. **Dichiarazione T0:** Se confermato (o in caso di fondato sospetto prudenziale), annotare **data e ora esatta (T0)** in `form-csirt-notification-draft.md` e informare l'Organo di Amministrazione.

### Fase 2 — Contenimento e Preservazione Evidenze (`RS.MA-01`, `A.5.28`)
1. **Isolamento rapido:** Isolare gli host compromessi a livello di rete (disconnessione VLAN/switch o blocco regole su pfSense/OPNsense) **senza spegnere le macchine** ove possibile, per non perdere memoria volatile e sessioni attive.
2. **Revoca credenziali:** Disabilitare immediatamente gli account AD/VPN/M365 sospetti e revocare i certificati OpenVPN (CRL) o peer WireGuard compromessi.
3. **Preservazione forense:** Eseguire uno **snapshot** delle VM coinvolte su Proxmox VE (marcato `DO-NOT-DELETE`) ed esportare i log originali da Wazuh e firewall in un archivio read-only con hash SHA-256.

### Fase 3 — Notifiche Obbligatorie CSIRT Italia (`RS.CO-02`)
1. **Entro 24 ore da T0 (Preallarme):** Compilare la Sezione 1–2 di `form-csirt-notification-draft.md` e inviare il Preallarme sul portale CSIRT Italia (indicando se si sospetta natura illecita/malevola o impatto transfrontaliero).
2. **Entro 72 ore da T0 (Notifica):** Aggiornare il portale con gravità, impatto stimato e **IOC** (IP malevoli, hash file, domini C2 estratti da Wazuh/Suricata). Contestualmente, se coinvolti dati personali, il DPO valuta la notifica al Garante Privacy.
3. **Entro 1 mese (Relazione Finale):** Inviare la descrizione dettagliata della causa radice, delle mitigazioni applicate e dell'impatto finale (oppure una relazione sui progressi se l'incidente è ancora aperto).

### Fase 4 — Bonifica, Ripristino e Post-Mortem (`A.5.27`)
1. Ripristinare i sistemi esclusivamente da **backup immutabili verificati** (`immutable-backup-proxmox-pbs.md` / `immutable-backup-veeam-m365.md`) dopo aver eliminato il vettore di ingresso (patching/reset credenziali).
2. Condurre una **Root Cause Analysis (RCA)** entro 15 giorni dalla chiusura, aggiornando `reg-02-risk-register.csv` e le regole di rilevamento Wazuh/Suricata.

---

## 4. Gestione Anomalie ed Escalation
* **Indisponibilità del Referente CSIRT:** Subentra automaticamente il **Sostituto** registrato sul Portale ACN (`raci-governance-matrix.md`).
* **Indisponibilità del Portale CSIRT Italia:** Utilizzare i canali alternativi di emergenza indicati da ACN/CSIRT Italia conservando prova dell'invio (PEC/email/screenshot con timestamp).

---

## 5. Registro Evidenze di Esecuzione (Audit Trail)

| Data (T0) | ID Incidente | Fattispecie (`IS-1/2/3`) | Protocollo CSIRT 24h | Protocollo CSIRT 72h | Esito / Note RCA |
| :--- | :--- | :---: | :--- | :--- | :--- |
| `YYYY-MM-DD HH:MM` | `INC-2026-001` | `IS-X` | `[ID / N/A]` | `[ID / N/A]` | `[Link report RCA / Simulazione]` |

---

## 6. Storico Revisioni

| Versione | Data | Autore | Modifiche |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | Prima emissione |
