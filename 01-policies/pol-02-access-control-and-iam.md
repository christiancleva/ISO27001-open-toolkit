---
id: POL-02
title: Politica di Controllo degli Accessi, IAM e Autenticazione (MFA)
version: 1.0.0
status: draft
owner: System Administrator / IT Manager
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.3
  - A.5.11
  - A.5.15
  - A.5.16
  - A.5.17
  - A.5.18
  - A.6.7
  - A.7.7
  - A.7.9
  - A.7.10
  - A.8.2
  - A.8.3
  - A.8.5
  - A.8.18
  - A.6.5
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 24.2.i, Art. 24.2.l
  - Determinazione ACN 379907/2025 - Allegato 1 (PR.AA-01, PR.AA-03, PR.AA-05, PR.IR-01, PR.DS-01)
related_docs:
  - ../00-isms-core/raci-governance-matrix.md
  - ../03-registers/reg-01-critical-assets.csv
technical_bridge:
  - ../04-technical-bridge/hardening-linux-and-ad.md
  - ../04-technical-bridge/network-segmentation-firewall.md
---

# [POL-02] - Politica di Controllo degli Accessi, IAM e Autenticazione

## 1. Scopo e Obiettivi
Regolare il ciclo di vita delle identità digitali, l'assegnazione dei privilegi e l'autenticazione sicura sui sistemi informativi e di rete rilevanti, riducendo il rischio di compromissione delle credenziali e movimento laterale (`ISO 27001 A.5.15–A.5.18, A.8.2, A.8.5` e `ACN PR.AA-01, PR.AA-03, PR.AA-05`).

---

## 2. Perimetro di Applicazione (Scope)
* **Personale:** Tutti gli utenti interni, amministratori di sistema e account di servizio.
* **Sistemi:** Active Directory, server Linux/Windows, hypervisor (Proxmox VE), backup (PBS/Veeam), firewall (pfSense/OPNsense), servizi cloud/Microsoft 365 e VPN.
* **Terze Parti:** Fornitori esterni con accesso remoto o applicativo temporaneo.

---

## 3. Regole e Requisiti Operativi

### 3.1 Gestione Identità e Ciclo di Vita (`PR.AA-01`, `A.5.16`)
* **Utenze Nominali:** Ogni utente dispone di un account individuale e univoco. È vietato l'uso di account condivisi tra più persone.
* **Onboarding e Offboarding (`A.5.11`, `A.6.5`):** L'attivazione di nuovi account richiede autorizzazione formale. In caso di cessazione del rapporto o cambio mansione, gli account e gli accessi VPN/cloud devono essere **disabilitati immediatamente** (entro il giorno stesso della cessazione).

### 3.2 Minimo Privilegio e Account Amministrativi (`PR.AA-05`, `A.8.2`)
* **Least Privilege:** I permessi su file server, ERP e database sono concessi esclusivamente in base al ruolo (*need-to-know*).
* **Separazione Account Admin (Modello a 2 Account):** Gli amministratori utilizzano un account standard (senza privilegi elevati) per l'operatività quotidiana (email, navigazione web) e un **account privilegiato dedicato** esclusivamente per l'amministrazione dei sistemi.
* **Revisione Periodica (`A.5.18`):** I gruppi privilegiati (es. `Domain Admins`, `sudoers`, console firewall/backup) sono riesaminati **trimestralmente**; gli accessi standard almeno annualmente.

### 3.3 Autenticazione Sicura, Password e MFA (`PR.AA-03`, `A.8.5`)
* **MFA Obbligatoria:** L'autenticazione a più fattori (TOTP / FIDO2 / certificato + OTP) è **obbligatoria** su:
  1. Tutti gli accessi remoti (**VPN**).
  2. Tutti gli **account privilegiati** e le console di gestione (firewall, hypervisor, backup, SIEM, Active Directory).
  3. Tutti i servizi **cloud / email** (es. Microsoft 365).
* **Policy Password (`A.5.17`):** Lunghezza minima **14 caratteri** (16+ per account amministrativi), blocco dopo 5 tentativi errati, divieto di riutilizzo tra sistemi diversi e uso di password manager aziendale.

### 3.4 Accesso Remoto, Endpoint e Supporti Removibili (`A.6.7`, `A.7.9`, `A.7.10`)
* **Accesso Remoto (`PR.IR-01`):** Consentito esclusivamente tramite VPN cifrata con MFA (OpenVPN/WireGuard) o bastion autorizzato. È vietata l'esposizione diretta su Internet di RDP (`3389`) o SMB (`445`).
* **Endpoint e USB:** I laptop aziendali devono avere cifratura completa del disco (BitLocker/LUKS) e blocco schermo automatico dopo 5–10 minuti di inattività (`A.7.7`). Le porte USB di archiviazione sono bloccate via GPO salvo eccezioni autorizzate.

---

## 4. Ruoli e Responsabilità

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva la policy e autorizza eventuali eccezioni ad alto rischio. |
| **IT Manager** | Autorizza l'assegnazione di privilegi elevati e supervisiona le revisioni periodiche. |
| **System Administrator** | Configura GPO, SSH, MFA e VPN secondo `hardening-linux-and-ad.md` e `network-segmentation-firewall.md`. |
| **HR** | Comunica tempestivamente all'IT nuovi ingressi, cambi ruolo e cessazioni. |

---

## 5. Eccezioni e Gestione del Rischio
Eventuali eccezioni temporanee (es. sistemi legacy non compatibili con MFA) devono essere compensate tramite isolamento di rete (`VLAN 70`), registrate in `reg-02-risk-register.csv` e approvate dalla Direzione.

---

## 6. Conformità ed Evidenze di Audit
- [ ] Export trimestrale dei gruppi privilegiati AD e Linux `sudoers` (`PR.AA-01`, `A.8.2`).
- [ ] Evidenza di attivazione MFA su VPN, console amministrative e Microsoft 365 (`PR.AA-03`).
- [ ] Report GPO e stato cifratura BitLocker/LUKS sui laptop aziendali (`PR.DS-01`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
