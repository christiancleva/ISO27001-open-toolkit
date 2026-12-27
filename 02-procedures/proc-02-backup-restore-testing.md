---
id: PROC-02
title: Procedura Operativa di Verifica e Test di Ripristino Backup (PBS / Veeam / M365)
version: 1.0.0
status: draft
owner: System Administrator
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.30
  - A.5.37
  - A.8.13
  - A.8.14
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.c
  - Determinazione ACN 379907/2025 - Allegato 1 (PR.DS-11, RC.RP-01, ID.IM-04)
related_docs:
  - ../01-policies/pol-03-backup-and-business-continuity.md
  - ../03-registers/reg-01-critical-assets.csv
  - ../03-registers/reg-05-non-conformities-capa.csv
technical_bridge:
  - ../04-technical-bridge/immutable-backup-proxmox-pbs.md
  - ../04-technical-bridge/immutable-backup-veeam-m365.md
  - ../04-technical-bridge/snippets/backup/verify_pbs_immutability.sh
---

# [PROC-02] — Verifica Integrità e Test Trimestrale di Ripristino Backup

## 1. Scopo e Condizioni di Attivazione (Trigger)
* **Scopo:** Dimostrare in modo oggettivo che i backup immutabili (on-premise e cloud/M365) sono integri, decifrabili e ripristinabili entro gli obiettivi **RPO/RTO** definiti in `reg-01-critical-assets.csv`.
* **Frequenza / Trigger:**
  * **Settimanale (Automatica):** Job di verifica integrità su PBS / Veeam.
  * **Trimestrale (Manuale):** Test reale di restore a rotazione su almeno un asset critico on-premise + un campione **Microsoft 365** (se in perimetro).
  * **Straordinaria:** Dopo modifiche strutturali ai sistemi di backup o sostituzione hardware.
* **SLA / Obiettivo:** Tempo di ripristino misurato **inferiore o uguale** all'RTO dichiarato per l'asset testato.

---

## 2. Prerequisiti, Ruoli e Strumenti
* **Esecutore (`R`):** System Administrator
* **Validatore (`A`):** IT Manager
* **Strumenti e Accessi:**
  * Console **Proxmox VE / PBS** e/o **Veeam B&R CE / VB365 CE** (con MFA)
  * Chiave di decifratura backup custodita nel password manager aziendale (verifica periodica di accessibilità)
  * Rete di test isolata: **`VLAN 70 (OT-LAB)`** (priva di routing verso produzione e Internet per evitare conflitti IP/AD)

---

## 3. Flusso Operativo

```mermaid
flowchart LR
    A[1. Selezione Asset Critico<br/>reg-01-critical-assets.csv] --> B[2. Restore su Rete Isolata<br/>VLAN 70 - No Bridge Prod]
    B --> C[3. Avvio & Verifica Dati<br/>+ Misura RTO / RPO]
    C --> D{Esito OK &<br/>entro RTO?}
    D -->|Sì| E[4. Pulizia Ambiente Test<br/>& Archiviazione Report]
    D -->|No| F[5. Apertura Azione Correttiva<br/>& Ripetizione entro 7gg]
```

### Fase 1 — Preparazione e Selezione Target
1. Selezionare a rotazione un asset critico da `../03-registers/reg-01-critical-assets.csv` (es. Q1: Domain Controller / AD; Q2: File Server / ERP; Q3: Configurazione Firewall `config.xml` + Database; Q4: Replica Off-Site PBS/Veeam).
2. Verificare che l'ultimo job automatico di verifica integrità (`PBS Verify` / `Veeam Health Check`) non riporti errori *(su Proxmox PBS è possibile automatizzare la raccolta evidenze con [`../04-technical-bridge/snippets/backup/verify_pbs_immutability.sh`](../04-technical-bridge/snippets/backup/verify_pbs_immutability.sh))*.
3. Annotare l'**orario di inizio test** (per il calcolo dell'RTO) e il timestamp dell'ultimo snapshot disponibile (per la verifica dell'RPO).

### Fase 2 — Esecuzione del Ripristino Isolato
* **Scenario A — VM / Server (Proxmox PBS o Veeam CE):**
  1. Avviare il restore della VM su un nuovo VMID di test, collegando la scheda di rete **esclusivamente alla `VLAN 70` isolata** (o disconnessa).
  2. Attendere il completamento del ripristino e avviare la VM.
  3. Eseguire il login da console, verificare l'integrità del filesystem, l'avvio dei servizi core (es. SQL, SMB, servizi applicativi) e la leggibilità di almeno 3 file/record campione recenti.
* **Scenario B — Microsoft 365 (Veeam VB365 CE):**
  1. Aprire *Veeam Explorer for Exchange / SharePoint / OneDrive* sull'ultimo snapshot disponibile.
  2. Ripristinare una cartella o email campione in una casella/cartella di test dedicata e verificarne la completa leggibilità.
* **Scenario C — Firewall (`config.xml`):**
  1. Decifrare l'ultimo backup automatico di `config.xml` usando la password custodita nel password manager e verificarne la validità sintattica/importazione su una VM OPNsense/pfSense di test in `VLAN 70`.

### Fase 3 — Misurazione RTO/RPO e Pulizia
1. Annotare l'**orario di completamento** (servizio operativo) e calcolare l'**RTO effettivo**.
2. Confrontare RPO e RTO misurati con i valori target in `reg-01-critical-assets.csv`.
3. Salvare gli screenshot di evidenza (log restore completato + schermata servizio avviato) nell'archivio audit.
4. **Distruggere la VM/dati di test** al termine della verifica per liberare risorse.

---

## 4. Gestione Anomalie ed Escalation
* **Restore fallito, dati corrotti o chiave mancante:** Classificare il test come `FAIL`, informare immediatamente l'IT Manager, aprire un'azione correttiva prioritaria e ripetere il test entro **7 giorni**.
* **RTO superato:** Valutare interventi infrastrutturali (es. banda rete backup, storage SSD) o aggiornare formalmente l'RTO nel registro asset/BCP con approvazione della Direzione.

---

## 5. Registro Evidenze di Esecuzione (Audit Trail)

| Data | Esecutore | Asset Testato (`asset_id`) | Sorgente (PBS / Veeam / M365) | RPO Misurato | RTO Misurato vs Target | Esito (`PASS`/`FAIL`) | Link Evidenza |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| `YYYY-MM-DD` | `[Nome]` | `AST-002` | `PBS On-Site` | `12h` | `45m / 4h` | `PASS` | `[Screenshot / Ticket #]` |

---

## 6. Storico Revisioni

| Versione | Data | Autore | Modifiche |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | Prima emissione |
