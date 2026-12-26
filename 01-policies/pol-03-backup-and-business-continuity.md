---
id: POL-03
title: Politica di Backup, Immutabilità e Continuità Operativa (BCP/DRP)
version: 1.0.0
status: draft
owner: System Administrator / IT Manager
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.29
  - A.5.30
  - A.8.6
  - A.8.13
  - A.8.14
  - A.5.23
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.c
  - Determinazione ACN 379907/2025 - Allegato 1 (PR.DS-11, ID.IM-04, RC.RP-01)
related_docs:
  - ../02-procedures/proc-02-backup-restore-testing.md
  - ../03-registers/reg-01-critical-assets.csv
technical_bridge:
  - ../04-technical-bridge/immutable-backup-proxmox-pbs.md
  - ../04-technical-bridge/immutable-backup-veeam-m365.md
  - ../04-technical-bridge/monitoring-wazuh-zabbix.md
---

# [POL-03] - Politica di Backup, Immutabilità e Continuità Operativa

## 1. Scopo e Obiettivi
Garantire la disponibilità e il ripristino tempestivo di dati, configurazioni e servizi rilevanti a fronte di attacchi ransomware, guasti hardware o disastri, in conformità a **ISO/IEC 27001:2022 (`A.5.29`, `A.5.30`, `A.8.13`)** e **ACN Determinazione 379907/2025 (`PR.DS-11`, `ID.IM-04`, `RC.RP-01`)**.

---

## 2. Perimetro di Applicazione (Scope)
* **Sistemi On-Premise:** Tutti i server virtuali e fisici, database, file server, configurazioni di firewall/switch e log di sicurezza censiti in `reg-01-critical-assets.csv`.
* **Servizi Cloud / SaaS:** Dati aziendali ospitati su piattaforme esterne (es. Microsoft 365 — Exchange, SharePoint, OneDrive, Teams) per coprire il *Shared Responsibility Model* (`A.5.23`).

---

## 3. Regole e Requisiti Operativi

### 3.1 Strategia di Backup 3-2-1-1-0 e Immutabilità (`PR.DS-11`, `A.8.13`)
* **Regola 3-2-1-1-0:** Per tutti gli asset critici devono essere mantenute almeno **3 copie** dei dati, su **2 supporti/sistemi distinti**, di cui **1 copia off-site**, **1 copia immutabile o offline (air-gapped)** e **0 errori** di verifica non risolti.
* **Isolamento e Immutabilità:** I sistemi di backup (es. Proxmox Backup Server o Veeam con Hardened Linux Repository) devono risiedere su una VLAN dedicata (`VLAN 30`), **non** essere uniti al dominio Active Directory, proteggere le console con MFA e impedire la cancellazione/modifica dei backup da parte dei server di produzione (token append-only o flag immutabile Linux).
* **Cifratura (`PR.DS-01`):** Tutti i backup (specialmente le copie off-site e cloud) devono essere cifrati (AES-256) con chiavi di decifratura custodite in modo sicuro al di fuori dell'infrastruttura di produzione.

### 3.2 Obiettivi di Ripristino (RPO / RTO) e Piani BCP/DRP (`ID.IM-04`, `A.5.30`)
* **Definizione RPO/RTO:** Ogni sistema rilevante ha obiettivi documentati di *Recovery Point Objective* (RPO — massima perdita dati accettabile) e *Recovery Time Objective* (RTO — tempo massimo di ripristino) registrati in `../03-registers/reg-01-critical-assets.csv`.
* **Monitoraggio Continuo (`A.8.6`):** L'esito giornaliero dei job di backup, lo stato degli UPS e lo spazio residuo sui repository sono monitorati automaticamente tramite Zabbix/Wazuh con alert immediato in caso di fallimento.

### 3.3 Verifica Integrità e Test di Ripristino (`RC.RP-01`, `proc-02`)
* **Verifiche Automatiche:** I job di verifica crittografica/integrità dei backup devono essere eseguiti almeno settimanalmente.
* **Test di Restore Manuali:** Almeno **trimestralmente** viene eseguito un test di ripristino reale su rete isolata (`VLAN 70`) a rotazione sugli asset critici (inclusi dati SaaS/M365), documentando tempi effettivi (RTO/RPO) ed esito secondo `../02-procedures/proc-02-backup-restore-testing.md`.

---

## 4. Ruoli e Responsabilità

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva i piani di continuità operativa (`ID.IM-04`) e valida gli obiettivi RPO/RTO aziendali. |
| **IT Manager** | Supervisiona i risultati dei test trimestrali di restore e coordina l'attivazione del DRP in caso di crisi. |
| **System Administrator** | Gestisce l'infrastruttura di backup (PBS e/o Veeam CE), monitora gli esiti giornalieri ed esegue i test di restore. |

---

## 5. Eccezioni e Gestione del Rischio
Eventuali asset rilevanti privi di copia immutabile o con RPO/RTO non allineati devono essere censiti in `../03-registers/reg-02-risk-register.csv` con piano di adeguamento approvato dalla Direzione.

---

## 6. Conformità ed Evidenze di Audit
- [ ] Log di verifica integrità backup e configurazione immutabilità (PBS / Veeam HLR) (`PR.DS-11`).
- [ ] Report dei test trimestrali di ripristino (`proc-02-backup-restore-testing.md`) con confronto RPO/RTO (`RC.RP-01`).
- [ ] Evidenza di backup configurazioni firewall (`config.xml`) e servizi SaaS/M365 (`A.8.13`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
