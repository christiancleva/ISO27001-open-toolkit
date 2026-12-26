---
id: POL-01
title: Politica Generale di Sicurezza delle Informazioni e Governance
version: 1.0.0
status: draft
owner: Management / CISO
review_cycle: annual
last_updated: 2026-12-25
iso_27001_2022:
  - Clause 5.2
  - A.5.1
  - A.5.4
  - A.5.10
  - A.5.12
  - A.5.31
  - A.6.2
  - A.6.3
  - A.7.1
  - A.7.14
  - A.8.24
  - Clause 6.3
  - Clause 7.5
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 23, Art. 24.2.a, Art. 24.2.g, Art. 24.2.h
  - Determinazione ACN 379907/2025 - Allegato 1 (GV.PO-01, GV.PO-02, GV.RM-03, GV.RR-04, PR.AT-01, PR.AA-06, PR.DS-01, PR.DS-02)
related_docs:
  - ../00-isms-core/isms-scope.md
  - ../00-isms-core/soa-iso27001-nis2.csv
  - ../00-isms-core/raci-governance-matrix.md
  - ../03-registers/reg-02-risk-register.csv
  - ../05-nis2-italy-overlay/acn-obligations-calendar.md
technical_bridge:
  - ../04-technical-bridge/hardening-linux-and-ad.md
  - ../04-technical-bridge/network-segmentation-firewall.md
---

# [POL-01] - Politica Generale di Sicurezza delle Informazioni e Governance

## 1. Scopo e Obiettivi
La presente policy definisce i principi generali del Sistema di Gestione della Sicurezza delle Informazioni (SGSI) di `[Nome Azienda]` per garantire **riservatezza, integrità e disponibilità** delle informazioni e dei sistemi informativi e di rete rilevanti, in conformità a **ISO/IEC 27001:2022**, **D.Lgs. 138/2024** e **Determinazione ACN 379907/2025**.

---

## 2. Perimetro di Applicazione (Scope)
* **Personale:** Tutti i dipendenti, collaboratori, amministratori di sistema e componenti dell'Organo di Amministrazione.
* **Sistemi e Asset:** Tutti gli asset fisici, logici, cloud e di rete rientranti nel perimetro definito in `../00-isms-core/isms-scope.md` e censiti in `../03-registers/reg-01-critical-assets.csv`.
* **Terze Parti:** Fornitori ICT e consulenti con accesso fisico o logico alle risorse aziendali.

---

## 3. Regole e Requisiti Operativi

### 3.1 Governance, Gestione del Rischio e Conformità
* **Gestione del Rischio (`GV.RM-03`, `ID.RA-05`):** La valutazione e il riesame dei rischi (`reg-02-risk-register.csv`) sono eseguiti con cadenza **almeno annuale** (superando il minimo biennale richiesto da ACN `ID.RA-05`), nonché in caso di cambiamenti significativi o incidenti rilevanti.
* **Conformità Normativa (`A.5.31`):** Gli adempimenti verso ACN/CSIRT Italia e il Garante Privacy (GDPR) sono monitorati secondo le scadenze in `../05-nis2-italy-overlay/acn-obligations-calendar.md`.

### 3.2 Controllo delle Informazioni Documentate (Clausola 7.5)
* Tutta la documentazione del SGSI (policy, procedure, metodologie e registri) è gestita con approccio *Compliance-as-Code* tramite repository **Git** (storico immutabile delle modifiche, tracciabilità dell'autore e data di commit) e **frontmatter YAML** strutturato (`id`, `version`, `status`, `owner`, `last_updated`).
* I documenti passano allo stato `approved` solo previa validazione formale della Direzione (`template-management-review.md`); le versioni obsolete restano archiviate nello storico Git e non possono essere utilizzate operativamente.

### 3.3 Pianificazione delle Modifiche al SGSI (Clausola 6.3)
* Ogni modifica strutturale al SGSI (variazioni di perimetro/sedi, nuovi codici ATECO/servizi NIS2, cambi nei ruoli chiave o nell'architettura di sicurezza) deve essere pianificata in modo controllato, valutandone preventivamente finalità, impatti su rischi/risorse e disponibilità delle competenze.
* Le modifiche di governance e perimetro sono approvate dall'Organo di Amministrazione in sede di **Riesame della Direzione** (`template-management-review.md`, punto `9.3.3(b)`); le modifiche tecniche e infrastrutturali seguono il flusso di Change Request definito in **`PROC-05`** (`02-procedures/proc-05-vulnerability-and-change-management.md`).


### 3.4 Classificazione, Crittografia e Uso Accettabile
* **Classificazione delle Informazioni (`A.5.12`):** I dati aziendali sono classificati in 4 livelli: *Pubblico*, *Interno*, *Riservato* e *Critico/Rilevante NIS2*.
* **Crittografia (`PR.DS-01`, `PR.DS-02`, `A.8.24`):** I dati *Riservati* e *Critici* devono essere cifrati sia a riposo (BitLocker/LUKS su laptop e backup cifrati) sia in transito (TLS 1.2+/1.3, VPN moderne).
* **Uso Accettabile (`A.5.10`):** Dispositivi aziendali, posta elettronica e accessi di rete sono destinati esclusivamente ad attività lavorative. È vietata l'installazione di software non autorizzato e la condivisione di dati aziendali su servizi cloud personali.
* **Smaltimento Sicuro (`A.7.14`):** Dischi e supporti dismessi devono essere sottoposti a cancellazione sicura (wiping certificato) o distruzione fisica prima dello smaltimento.

### 3.5 Risorse Umane, Formazione e Sicurezza Fisica
* **Affidabilità e Contratti (`GV.RR-04`, `A.6.2`):** I contratti di lavoro e gli incarichi includono clausole di riservatezza e rispetto delle policy di sicurezza.
* **Formazione Obbligatoria (`PR.AT-01`, Art. 23):** L'Organo di Amministrazione segue formazione specifica sui rischi cyber; tutto il personale partecipa a sessioni annuali di awareness con registrazione formale delle presenze.
* **Sicurezza Fisica (`PR.AA-06`, `A.7.1`):** Sale server, armadi rack e locali tecnici devono essere chiusi a chiave con accesso limitato al personale autorizzato; eventuali manutentori esterni accedono solo se accompagnati.

---

## 4. Ruoli e Responsabilità
In coerenza con `../00-isms-core/raci-governance-matrix.md`:

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva le policy, il piano rischi e sovrintende all'attuazione delle misure (Art. 23 D.Lgs. 138/2024). |
| **IT Manager / CISO** | Coordina il SGSI, pianifica gli audit interni e propone gli aggiornamenti annuali delle policy. |
| **System Administrator** | Attua i controlli tecnici e conserva le evidenze operative. |
| **HR / Facility** | Gestisce formazione, clausole contrattuali, onboarding/offboarding e sicurezza fisica dei locali. |

---

## 5. Eccezioni e Gestione del Rischio
Qualsiasi deroga temporanea deve essere motivata per iscritto, supportata da controlli compensativi, registrata in `../03-registers/reg-02-risk-register.csv` con scadenza definita e approvata dalla Direzione (`ID.RA-06`).

---

## 6. Conformità ed Evidenze di Audit
- [ ] Verbale di approvazione annuale delle policy da parte dell'Organo di Amministrazione (`GV.PO-01/02`).
- [ ] Registro della formazione dipendenti e attestati di formazione del Management (`PR.AT-01`).
- [ ] Registro dei Rischi (`reg-02-risk-register.csv`) aggiornato e approvato (`ID.RA-05`).

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)
Riesame obbligatorio **almeno annuale** o a seguito di incidenti significativi / aggiornamenti ACN.

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-25` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
