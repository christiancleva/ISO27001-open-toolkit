---
id: POL-06
title: Politica di Sicurezza nella Catena di Approvvigionamento (Supply Chain ICT)
version: "1.0.0"
status: draft
owner: IT Manager / Management
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - A.5.19
  - A.5.20
  - A.5.21
  - A.5.22
  - A.5.23
  - A.6.6
  - A.7.6
  - A.8.30
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 24.2.d"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.SC-01, GV.SC-02, GV.SC-04, GV.SC-05, GV.SC-07, ID.AM-04)"
related_docs:
  - "../02-procedures/proc-03-supplier-security-onboarding.md"
  - "../03-registers/reg-03-suppliers-inventory.csv"
  - "../05-nis2-italy-overlay/acn-obligations-calendar.md"
technical_bridge:
  - "../04-technical-bridge/network-segmentation-firewall.md"
  - "../04-technical-bridge/immutable-backup-veeam-m365.md"
---

# [POL-06] - Politica di Sicurezza nella Catena di Approvvigionamento (Supply Chain)

## 1. Scopo e Obiettivi
Governare i rischi di sicurezza informatica derivanti dai fornitori di prodotti, servizi ICT e piattaforme cloud/SaaS, assicurando che l'esternalizzazione non introduca vulnerabilità non controllate nei sistemi rilevanti (`ISO/IEC 27001:2022 A.5.19–A.5.23` e `ACN GV.SC-01, GV.SC-02, GV.SC-04, GV.SC-05, GV.SC-07, ID.AM-04`).

---

## 2. Perimetro di Applicazione (Scope)
* **Fornitori ICT Rilevanti:** MSP, manutentori ERP/database, provider di connettività/hosting, fornitori di backup off-site, sviluppatori software esterni (`A.8.30`) e fornitori cloud/SaaS (es. Microsoft 365).
* **Funzioni Interne:** Direzione, Acquisti/Procurement, Legale e Team IT.

---

## 3. Regole e Requisiti Operativi

### 3.1 Censimento e Coinvolgimento Preventivo (`GV.SC-01`, `GV.SC-04`, `ID.AM-04`)
* **Security by Design negli Acquisti (`GV.SC-01`):** La funzione IT/Sicurezza deve essere coinvolta prima della firma di qualsiasi contratto per l'acquisizione di nuovi servizi cloud, software o manutenzioni ICT con accesso ai sistemi aziendali.
* **Inventario Fornitori (`GV.SC-04`, `ID.AM-04`):** Tutti i fornitori ICT rilevanti e i servizi cloud esterni sono censiti e classificati per criticità in `../03-registers/reg-03-suppliers-inventory.csv`. L'elenco è aggiornato sul **Portale ACN** nella finestra annuale (15 aprile – 31 maggio).

### 3.2 Valutazione del Rischio e Clausole Contrattuali (`GV.SC-05`, `GV.SC-07`)
* **Valutazione Pre-Contrattuale (`GV.SC-07`):** Prima dell'onboarding, ogni fornitore critico o ad alto rischio è valutato tramite certificazioni valide (es. ISO/IEC 27001, SOC 2) o questionario di sicurezza dedicato (`../02-procedures/proc-03-supplier-security-onboarding.md`).
* **Clausole di Sicurezza (`GV.SC-05`, `A.5.20`, `A.6.6`):** I contratti e gli accordi con i fornitori rilevanti devono includere:
  1. Accordi di riservatezza (NDA) e obblighi di protezione dei dati.
  2. Obbligo di **notifica tempestiva** all'organizzazione in caso di incidente di sicurezza che coinvolga i servizi erogati (per consentire il rispetto del termine di 24 ore verso CSIRT Italia).
  3. Definizione chiara dei ruoli e delle responsabilità di sicurezza del personale terzo (`GV.SC-02`).

### 3.3 Controllo degli Accessi di Terze Parti e Offboarding (`GV.SC-02`, `A.7.6`)
* **Accesso Remoto Controllato:** Gli account VPN/bastion dei fornitori sono **disabilitati per default**, attivati solo per finestre di manutenzione approvate, protetti da MFA e isolati su subnet dedicata limitata al solo sistema target (`network-segmentation-firewall.md`).
* **Accesso Fisico (`A.7.6`):** I tecnici esterni accedono a sale server o locali tecnici esclusivamente accompagnati da personale IT autorizzato.
* **Riesame e Cessazione (`A.5.22`):** Il rischio dei fornitori critici è riesaminato almeno annualmente. Alla chiusura di un contratto, tutti gli accessi logici, le chiavi API e i certificati VPN vengono revocati immediatamente.

---

## 4. Ruoli e Responsabilità

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva la policy e valida l'accettazione di eventuali rischi residui legati a fornitori critici. |
| **IT Manager / Procurement** | Esegue la valutazione pre-contrattuale (`proc-03`), mantiene `reg-03-suppliers-inventory.csv` e verifica le clausole contrattuali. |
| **System Administrator** | Configura gli accessi VPN/bastion isolati con MFA, abilita/disabilita gli account a finestra e revoca gli accessi a fine contratto. |
| **Punto di Contatto ACN** | Aggiorna l'elenco dei fornitori rilevanti sul Portale ACN entro il 31 maggio di ogni anno. |

---

## 5. Eccezioni e Gestione del Rischio
Qualora un fornitore critico non disponga di certificazioni o non accetti specifiche clausole contrattuali standard, il rischio residuo e le misure compensative tecniche (es. session recording su bastion, nessuna esposizione diretta) devono essere registrati in `../03-registers/reg-02-risk-register.csv` e approvati dalla Direzione.

---

## 6. Conformità ed Evidenze di Audit
- [ ] Inventario aggiornato `03-registers/reg-03-suppliers-inventory.csv` allineato alla scheda Portale ACN (`GV.SC-04`, `ID.AM-04`).
- [ ] Questionari di valutazione / certificati ISO 27001 raccolti e contratti con clausole di sicurezza/NDA (`GV.SC-05`, `GV.SC-07`).
- [ ] Log di abilitazione/disabilitazione accessi VPN fornitori (`GV.SC-02`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
