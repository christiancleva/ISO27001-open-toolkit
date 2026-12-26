---
id: NIS2-OVL-04
title: Modulo Bozza Notifica Incidente CSIRT Italia
version: "1.0.0"
status: draft
owner: CSIRT Referent
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - A.5.24
  - A.5.25
  - A.5.26
  - A.5.28
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 25"
  - "Determinazione ACN 379907/2025 - Allegato 3 (Soggetti Importanti)"
related_docs:
  - "acn-significant-incidents-all3.md"
  - "../01-policies/pol-04-incident-management-csirt.md"
  - "../02-procedures/proc-01-csirt-incident-workflow.md"
---

# Modulo Bozza — Notifica Incidente Significativo (CSIRT Italia)

Questo modulo è una **bozza operativa interna** per raccogliere e validare rapidamente le informazioni richieste dall'**Art. 25 del D.Lgs. 138/2024** prima dell'inserimento ufficiale sul portale **ACN / CSIRT Italia**.

> **Avvertenza di sicurezza:** Una volta compilato con dati reali di un incidente, salvare questo file esclusivamente in un archivio interno cifrato o in un repository **privato** ad accesso ristretto.

---

## 0. Dati Generali e Timeline

| Campo | Valore |
| :--- | :--- |
| **ID Incidente Interno** | `INC-YYYY-NNN` |
| **ID Pratica CSIRT Italia** | *(compilare dopo l'invio del preallarme)* |
| **Organizzazione (Soggetto Importante)** | `[Ragione Sociale]` |
| **Referente CSIRT / Compilatore** | `[Nome, Cognome, Email, Telefono]` |
| **Data/Ora Rilevamento Tecnico** | `YYYY-MM-DD HH:MM (UTC+1/UTC+2)` |
| **T0 — Data/Ora Consapevolezza (Incidente Significativo)** | `YYYY-MM-DD HH:MM (UTC+1/UTC+2)` |
| **Scadenza Preallarme (T0 + 24h)** | `YYYY-MM-DD HH:MM` |
| **Scadenza Notifica Incidente (T0 + 72h)** | `YYYY-MM-DD HH:MM` |
| **Scadenza Relazione Finale (Notifica + 1 mese)** | `YYYY-MM-DD` |

---

## 1. Preallarme (Entro 24 ore da T0)

*Obiettivo: allertare tempestivamente CSIRT Italia senza attendere l'analisi forense completa.*

### Classificazione Fattispecie (Allegato 3 — Det. ACN 379907/2025)
Selezionare una o più fattispecie applicabili:
- [ ] **IS-1** — Perdita di riservatezza, **verso l'esterno**, di dati digitali di proprietà o sotto il controllo del soggetto.
- [ ] **IS-2** — Perdita di integrità **con impatto verso l'esterno**, di dati digitali o sistemi
- [ ] **IS-3** — Perdita di disponibilità di servizi/sistemi oltre le soglie definite

### Valutazioni Obbligatorie di Preallarme
* **Si sospetta che l'incidente sia causato da un atto illecito o malevolo?**
  - [ ] Sì  |  [ ] No  |  [ ] In fase di accertamento
* **L'incidente potrebbe avere un impatto transfrontaliero (altri Stati membri UE)?**
  - [ ] Sì  |  [ ] No  |  [ ] In fase di accertamento
* **Si richiede supporto operativo/tecnico immediato da parte di CSIRT Italia?**
  - [ ] Sì  |  [ ] No

### Sintesi Iniziale (max 5–10 righe)
* **Asset / Servizi coinvolti (rif. `reg-01-critical-assets.csv`):** `[es. File Server SMB, Firewall perimetrale, ERP]`
* **Descrizione sintetica dell'evento:** `[Come è stato rilevato e cosa sta accadendo]`
* **Prime azioni di contenimento in corso:** `[es. Isolamento VLAN, revoca credenziali, blocco IP su pfSense]`

---

## 2. Notifica di Incidente (Entro 72 ore da T0)

*Obiettivo: aggiornare il preallarme con una prima valutazione di gravità, impatto e IOC.*

### Aggiornamento Stato e Gravità
* **Stato attuale dell'incidente:** `[ ] In corso  |  [ ] Contenuto  |  [ ] Risolto`
* **Aggiornamento su origine malevola / impatto transfrontaliero:** `[Conferma o rettifica rispetto al preallarme]`
* **Valutazione iniziale dell'impatto:**
  * **Servizi impattati e durata del disservizio:** `[es. Servizio X fermo per 4 ore]`
  * **Utenti / Clienti / Fornitori interessati:** `[Stima numerica o categorie]`
  * **Tipologia di dati coinvolti:** `[es. Dati tecnici, amministrativi, personali — indicare se avviata notifica GDPR al Garante]`

### Indicatori di Compromissione (IOC) Disponibili
*Estrarre da Wazuh, firewall (pfSense/OPNsense), log AD/Linux.*

| Tipo IOC | Valore (es. IP, Dominio, Hash SHA-256, Account) | Contesto / Fonte Rilevamento |
| :--- | :--- | :--- |
| `IP` | `198.51.100.10` *(esempio)* | Traffico outbound anomalo rilevato su pfSense |
| `SHA-256` | `[hash file malevolo]` | Alert FIM / Sysmon su Wazuh |
| `Domain / URL` | `[dominio-sospetto.example]` | Log DNS / Proxy |
| `Account` | `[nome-account-compromesso]` | Eventi di login anomali AD/VPN |

### Misure di Contenimento ed Eradicazione Applicate
1. `[es. Isolamento host compromesso e snapshot VM per analisi forense]`
2. `[es. Reset credenziali privilegiate e revoca sessioni VPN attive]`
3. `[es. Ripristino dati da backup immutabile Proxmox Backup Server (PBS)]`

---

## 3. Relazione Finale (Entro 1 mese dalla Notifica)

> **Nota:** Se l'incidente è ancora in corso alla scadenza del mese, compilare questa sezione come **Relazione sui progressi** e inviare la Relazione Finale entro **1 mese dalla risoluzione definitiva**.

* **Tipologia invio:** `[ ] Relazione Finale  |  [ ] Relazione sui Progressi (incidente ancora in corso)`
* **Data/Ora Chiusura Tecnica Incidente:** `YYYY-MM-DD HH:MM`

### Descrizione Dettagliata e Root Cause Analysis (RCA)
* **Tipo di minaccia / Vettore di attacco iniziale:** `[es. Phishing con furto credenziali, sfruttamento CVE-YYYY-NNNNN, misconfigurazione]`
* **Causa radice (Root Cause):** `[Analisi tecnica sintetica del perché l'incidente si è verificato]`
* **Impatto finale confermato (gravità, fermo operativo, impatto economico/operativo):** `[Dettaglio consolidato]`
* **Impatto transfrontaliero confermato:** `[Nessuno / Dettaglio Stati membri coinvolti]`

### Misure di Mitigazione e Miglioramento (Lesson Learned)
| Azione Correttiva / Preventiva | Controllo ISO 27001 / ACN | Stato | Owner |
| :--- | :--- | :--- | :--- |
| `[es. Applicazione patch critica e hardening SSH]` | `A.8.8 / PR.PS` | Completata | SysAdmin |
| `[es. Estensione MFA a tutti gli accessi remoti]` | `A.8.5 / PR.AA` | Completata | SysAdmin |
| `[es. Aggiornamento regole custom Wazuh]` | `A.8.16 / DE.CM` | In corso | SysAdmin |

---

## 4. Registro Invii sul Portale CSIRT Italia (Audit Trail)

| Fase | Data/Ora Invio | Protocollo / ID Ricevuta ACN | Inviato da |
| :--- | :--- | :--- | :--- |
| **Preallarme (24h)** | `YYYY-MM-DD HH:MM` | `[ID]` | `[Nome]` |
| **Notifica (72h)** | `YYYY-MM-DD HH:MM` | `[ID]` | `[Nome]` |
| **Relazione Finale (1 mese)** | `YYYY-MM-DD HH:MM` | `[ID]` | `[Nome]` |
