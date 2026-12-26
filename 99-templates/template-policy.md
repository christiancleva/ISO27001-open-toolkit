---
id: POL-XX
title: "[Titolo della Policy]"
version: "1.0.0"
status: draft # draft | in_review | approved | deprecated
owner: "[Owner — es. Management / IT Manager / CSIRT Referent]"
review_cycle: annual # obbligatorio almeno annuale per ACN GV.PO-02
last_updated: YYYY-MM-DD
iso_27001_2022:
  - A.5.1
  - "[A.X.Y]"
nis2_relevant: true # true | false
nis2_ref:
  - "D.Lgs. 138/2024 Art. 23, Art. 24.2.[x]" # o Art. 25 se gestione incidenti
  - "Determinazione ACN 379907/2025 - Allegato 1 ([es. GV.PO-01, PR.AA-01])"
related_docs:
  - "../00-isms-core/soa-iso27001-nis2.csv"
  - "../02-procedures/[proc-xx-nome.md]"
  - "../03-registers/[reg-xx-nome.csv]"
technical_bridge:
  - "../04-technical-bridge/[guida-tecnica.md]"
---

# [POL-XX] — [Titolo della Policy]

## 1. Scopo e Obiettivi
Definire in 3–5 righe l'obiettivo della policy, il rischio principale che intende mitigare e il collegamento con il Sistema di Gestione della Sicurezza delle Informazioni (ISO/IEC 27001:2022) e gli obblighi del **D.Lgs. 138/2024** / **Determinazione ACN 379907/2025**.

---

## 2. Perimetro di Applicazione (Scope)
La presente policy si applica a:
* **Personale:** `[es. Tutti i dipendenti, collaboratori, amministratori di sistema]`
* **Sistemi e Asset:** `[es. Tutti i sistemi informativi e di rete rilevanti censiti in reg-01-critical-assets.csv]`
* **Terze Parti:** `[es. Fornitori ICT e manutentori esterni con accesso ai sistemi in perimetro]`

---

## 3. Regole e Requisiti Operativi
*Regole asciutte, verificabili e prive di ambiguità. Ogni regola deve corrispondere a un controllo tecnico o organizzativo reale.*

### 3.1 [Area Tematica 1]
* **Requisito 1:** `[es. Tutti gli accessi remoti e privilegiati devono utilizzare autenticazione MFA (PR.AA-03).]`
* **Requisito 2:** `[es. È vietato l'utilizzo di account amministrativi condivisi (PR.AA-01).]`

### 3.2 [Area Tematica 2]
* **Requisito 3:** `[es. Ogni modifica critica deve essere tracciata e approvata prima del rilascio.]`
* **Requisito 4:** `[es. I log di sicurezza devono essere centralizzati e conservati in modo integro (PR.PS-04).]`

---

## 4. Ruoli e Responsabilità
In coerenza con `../00-isms-core/raci-governance-matrix.md`:

| Ruolo | Responsabilità Principale |
| :--- | :--- |
| **Organo di Amministrazione** | Approva la presente policy e ne riesamina l'efficacia almeno annualmente (Art. 23 D.Lgs. 138/2024, `GV.PO-01/02`). |
| **IT Manager / Owner** | Supervisiona l'applicazione operativa e gestisce eventuali richieste di eccezione. |
| **System Administrator** | Implementa i controlli tecnici secondo le guide in `04-technical-bridge/` e raccoglie le evidenze. |
| **Referente CSIRT** | Verifica l'allineamento rispetto ai requisiti di rilevamento e notifica ACN/CSIRT Italia. |

---

## 5. Eccezioni e Gestione del Rischio
Qualsiasi deroga temporanea ai requisiti di questa policy deve essere:
1. Motivata tecnicamente o operativamente per iscritto.
2. Accompagnata da **controlli compensativi** adeguati.
3. Registrata nel Registro dei Rischi (`../03-registers/reg-02-risk-register.csv`) con scadenza definita e approvata dall'Owner/Direzione (`ID.RA-06`).

---

## 6. Conformità ed Evidenze di Audit
Il rispetto della policy è verificato periodicamente tramite audit interni e controlli tecnici automatizzati. Evidenze minime da conservare:
- [ ] `[Evidenza 1 — es. Export configurazioni/report da Wazuh, Zabbix, OpenVAS o PBS]`
- [ ] `[Evidenza 2 — es. Log di verifica periodica o verbale di riesame]`

---

## 7. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)
La policy è sottoposta a riesame **almeno annuale**, oppure in via straordinaria a seguito di incidenti significativi, modifiche infrastrutturali rilevanti o aggiornamenti normativi ACN.

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `YYYY-MM-DD` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione |
