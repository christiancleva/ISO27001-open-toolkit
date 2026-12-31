---
id: PROC-04
title: Procedura Operativa di Gestione Ciclo di Vita Utenti (Onboarding/Offboarding) e Access Review
version: 1.0.0
status: draft
owner: System Administrator / HR
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.11
  - A.5.15
  - A.5.16
  - A.5.18
  - A.5.37
  - A.6.2
  - A.6.5
  - A.8.2
  - A.8.5
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.i, Art. 24.2.l
  - Determinazione ACN 379907/2025 - Allegato 1 (GV.RR-04, PR.AA-01, PR.AA-03, PR.AA-05)
related_docs:
  - ../01-policies/pol-02-access-control-and-iam.md
  - ../01-policies/pol-00-acceptable-use-employees.md
  - ../00-isms-core/raci-governance-matrix.md
  - ../03-registers/reg-06-training-awareness.csv
  - ../03-registers/reg-07-endpoint-fleet-inventory.csv
technical_bridge:
  - ../04-technical-bridge/hardening-linux-and-ad.md
  - ../04-technical-bridge/network-segmentation-firewall.md
  - ../04-technical-bridge/snippets/windows/audit_ad_baseline.ps1
  - ../04-technical-bridge/snippets/ansible/verify_linux_baseline.yml
---

# [PROC-04] — Ciclo di Vita Utenti (Onboarding/Offboarding) e Access Review

## 1. Scopo e Condizioni di Attivazione (Trigger)
* **Scopo:** Garantire che ogni accesso ai sistemi rilevanti sia autorizzato, nominale, protetto da MFA e revocato tempestivamente a fine rapporto, mantenendo il principio del minimo privilegio (`PR.AA-01`, `PR.AA-05`).
* **Frequenza / Trigger:**
  * **Onboarding / Cambio Ruolo:** Su comunicazione formale HR / Responsabile (almeno 3 giorni lavorativi prima dell'ingresso).
  * **Offboarding:** Immediatamente alla data/ora di cessazione del rapporto comunicata da HR.
  * **Access Review:** **Trimestrale** per account privilegiati (`Domain Admins`, `sudoers`, console firewall/backup/SIEM); **Annuale** per tutti gli utenti standard.
* **SLA Critico:** Disabilitazione account AD, VPN e Microsoft 365 **entro il giorno stesso** della cessazione (o **immediatamente** in caso di cessazione conflittuale).

---

## 2. Prerequisiti, Ruoli e Strumenti
* **Esecutore (`R`):** System Administrator (provisioning/revoca) + HR (comunicazione e firma `POL-00`)
* **Approvatore (`A`):** IT Manager / Responsabile di Area
* **Strumenti e Accessi:**
  * Console **Active Directory**, **Microsoft 365 Admin Center**, **pfSense/OPNsense** (OpenVPN/WireGuard) e server Linux (`/etc/sudoers`)
  * Regolamento Dipendenti: `../01-policies/pol-00-acceptable-use-employees.md`

---

## 3. Flusso Operativo

```mermaid
flowchart LR
    A[1. Ticket HR /<br/>Scadenza Trimestrale] --> B{Tipo Attività}
    B -->|Onboarding| C[Crea Account AD/M365 + MFA<br/>Firma POL-00 & Consegna PC]
    B -->|Offboarding| D[Disabilita AD/M365/VPN<br/>Revoca CRL & Ritiro Asset]
    B -->|Access Review| E[Export Gruppi Admin & VPN<br/>Verifica & Revoca Eccessi]
    C & D & E --> F[2. Archiviazione Evidenza<br/>Audit Trail]
```

### Fase 1 — Onboarding Nuovo Dipendente (`A.5.16`, `GV.RR-04`)
1. **Richiesta formale:** HR apre un ticket indicando nome, ruolo, data di ingresso, gruppi/cartelle richiesti e necessità di accesso remoto (VPN).
2. **Provisioning:** Il SysAdmin crea un account nominale standard (senza privilegi di amministratore locale), attiva obbligatoriamente **MFA** su Microsoft 365 e VPN, e prepara la workstation cifrata (BitLocker/LUKS) con antimalware/agent Wazuh attivi (`hardening-linux-and-ad.md`).
3. **Presa visione policy:** HR consegna `../01-policies/pol-00-acceptable-use-employees.md` raccogliendo la firma per accettazione e pianifica la sessione di awareness iniziale (`PR.AT-01`).

### Fase 2 — Offboarding e Cambio Ruolo (`A.5.11`, `A.6.5`)
1. **Revoca logica immediata:** Alla data di cessazione, il SysAdmin:
   * Disabilita l'account in **Active Directory** e revoca tutte le sessioni attive / token in **Microsoft 365** (`Sign out all sessions`).
   * Revoca il certificato **OpenVPN** tramite **CRL** (o elimina la chiave pubblica **WireGuard**) su pfSense/OPNsense.
   * Rimuove eventuali chiavi SSH dai server Linux e revoca accessi a portali terzi.
2. **Restituzione asset (`A.5.11`):** HR/IT ritira laptop, smartphone aziendale e badge fisici, compilando il verbale di riconsegna.
3. **Cambio ruolo:** In caso di spostamento interno, rimuovere prima i vecchi permessi prima di assegnare i nuovi per evitare accumulo di privilegi (*privilege creep*).

### Fase 3 — Revisione Periodica degli Accessi (Access Review) (`A.5.18`, `A.8.2`)
1. **Trimestrale (Privilegiati):** Esportare l'elenco dei membri di `Domain Admins`, `Administrators`, `/etc/sudoers` e degli account admin di Proxmox VE/PBS, Veeam, pfSense/OPNsense, Wazuh e M365 Global Admin *(per Active Directory e Linux sono disponibili gli script read-only [`../04-technical-bridge/snippets/windows/audit_ad_baseline.ps1`](../04-technical-bridge/snippets/windows/audit_ad_baseline.ps1) e [`../04-technical-bridge/snippets/ansible/verify_linux_baseline.yml`](../04-technical-bridge/snippets/ansible/verify_linux_baseline.yml))*.
2. **Verifica:** Confrontare l'export con l'elenco del personale attivo autorizzato, verificando:
   * Assenza di account condivisi o ex dipendenti.
   * Rispetto del modello a 2 account (admin separato da utente standard).
   * MFA attiva sul 100% degli account privilegiati e VPN.
3. **Pulizia:** Revocare immediatamente eventuali permessi non più giustificati e archiviare l'export datato e firmato dall'IT Manager.

---

## 4. Gestione Anomalie ed Escalation
* **Account attivo di un ex dipendente rilevato in review:** Disabilitare immediatamente l'account, verificare su **Wazuh** e **M365 Audit Log** eventuali accessi successivi alla data di cessazione; in caso di accesso non autorizzato, attivare `proc-01-csirt-incident-workflow.md` (`IS-1`).
* **Mancata restituzione dispositivo aziendale:** Eseguire wipe remoto (se MDM/M365 attivo), revocare tutte le sessioni e informare HR/Direzione.

---

## 5. Registro Evidenze di Esecuzione (Audit Trail)

| Data | Esecutore | Tipo (`Onboarding`/`Offboarding`/`Review`) | Utente / Gruppo Target | Azioni Verificate (AD/M365/VPN/POL-00) | Esito (`PASS`/`FAIL`) | Link Evidenza |
| :--- | :--- | :--- | :--- | :--- | :---: | :--- |
| `YYYY-MM-DD` | `[Nome]` | `Review` | `Domain Admins + sudoers + VPN` | `0 account orfani, MFA 100%` | `PASS` | `[Export CSV / Ticket #]` |

---

## 6. Storico Revisioni

| Versione | Data | Autore | Modifiche |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | Prima emissione |
