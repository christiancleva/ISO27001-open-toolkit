---
id: MGR-YYYY-XX
title: Verbale di Riesame della Direzione SGSI e Governance NIS2 (Clausola 9.3 / Art. 23)
version: "1.0.0"
status: draft
owner: Management / Board of Directors
last_updated: YYYY-MM-DD
iso_27001_2022:
  - Clause 6.3
  - Clause 9.1
  - Clause 9.3
  - "ISO/IEC 27001:2022/Amd 1:2024 (Climate Action Changes)"
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 23"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.PO-02, ID.IM-01)"
related_docs:
  - "../00-isms-core/isms-objectives-and-kpis.md"
  - "../00-isms-core/soa-iso27001-nis2.csv"
  - "../03-registers/reg-02-risk-register.csv"
  - "../03-registers/reg-05-non-conformities-capa.csv"
  - "../03-registers/reg-06-training-awareness.csv"
  - "../05-nis2-italy-overlay/acn-obligations-calendar.md"
---

# Verbale di Riesame della Direzione — `[Anno]`

## 1. Partecipanti e Dati Riunione
* **Data:** `YYYY-MM-DD`
* **Organo di Amministrazione (Art. 23 D.Lgs. 138/2024):** `[Nomi e cariche]`
* **Partecipanti Tecnici/Compliance:** `[IT Manager, Referente CSIRT, System Administrator, DPO (se applicabile)]`

---

## 2. Elementi in Ingresso (Input Obbligatori — Clausola 9.3.2)

1. **`9.3.2(a)` Stato delle azioni da riesami precedenti:** `[Sintesi azioni chiuse o ancora aperte dal verbale precedente]`
2. **`9.3.2(b)` Cambiamenti nei fattori esterni e interni (incluso `Amd 1:2024`):** `[es. Nuove Determine ACN, variazioni perimetro ATECO/NIS2, nuovi sistemi/fornitori critici; conferma pertinenza fattori climatici su sala server, HVAC e continuità elettrica]`
3. **`9.3.2(c)` Cambiamenti nelle esigenze e aspettative delle parti interessate (`Amd 1:2024`):** `[es. Nuovi requisiti contrattuali di clienti/partner, obblighi ACN/Garante Privacy, rivalutazione eventuali requisiti ESG/climatici delle parti interessate]`
4. **`9.3.2(d)` Prestazioni SGSI, Audit e NC/CAPA:** `[Sintesi andamento obiettivi OBJ-01..06 (vedi Sezione 3), risultati Audit Interni/Esterni (Clausola 9.2), stato NC/CAPA in reg-05-non-conformities-capa.csv e adempimenti Portale ACN entro 31 maggio]`
5. **`9.3.2(e)` Feedback delle parti interessate:** `[Segnalazioni, reclami, audit di seconda parte o riscontri ricevuti da clienti, dipendenti, fornitori ICT, autorità ACN/Garante]`
6. **`9.3.2(f)` Risultati valutazione rischi e stato piano di trattamento (`reg-02`):** `[N. rischi alti/critici aperti, avanzamento mitigazioni, eventuali eccezioni/accettazioni del rischio]`
7. **`9.3.2(g)` Opportunità di miglioramento continuo:** `[Proposte tecniche/organizzative emerse da audit, incidenti, scansioni OpenVAS o evoluzione infrastrutturale]`

---

## 3. Indicatori di Efficacia SGSI & NIS2 (KPI — Allineamento 6.2 → 9.1 → 9.3)

| ID | KPI / Metrica (`isms-objectives-and-kpis.md`) | Target | Valore Misurato | Stato (`OK`/`KO`) | Fonte Evidenza |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **OBJ-01** | `%` account admin, VPN e M365 protetti da **MFA** | `100%` | `[es. 100%]` | `OK` | `PROC-04` / Export AD & M365 |
| **OBJ-02** | Esito test di restore entro **RPO/RTO** target | `4/4` test `PASS` (`100%`) | `[es. 4/4 PASS]` | `OK` | `PROC-02` / PBS & Veeam HLR |
| **OBJ-03** | `%` patch **P1 (Critiche)** / **P2 (Alte)** applicate entro SLA | `≥ 95%` | `[es. 98%]` | `OK` | `PROC-05` / Report OpenVAS |
| **OBJ-04** | Tempo medio triage (`Rilevazione → T0`) e rispetto scadenze **CSIRT 24h/72h** da `T0` | Triage `< 2h` / Notifiche `100%` | `[es. 45 min / N/A]` | `OK` | `PROC-01` / `reg-04` |
| **OBJ-05** | `%` dipendenti con awareness annuale (*incl. AI Literacy*) e firma **`POL-00`** + formazione CdA Art. 23 | `100%` | `[es. 100%]` | `OK` | `reg-06-training-awareness.csv` |
| **OBJ-06** | `%` endpoint in uso con **cifratura disco** e **agent EDR/Wazuh** attivi | `100%` | `[es. 100%]` | `OK` | GLPI / `reg-07` |

---

## 4. Decisioni e Elementi in Uscita (Output — Clausola 9.3.3 & Art. 23)

L'Organo di Amministrazione, esaminati gli input e i KPI sopra riportati, **delibera e approva**:

- [ ] **Approvazione Annuale Policy & SoA (`GV.PO-02`):** Conferma/aggiornamento delle policy `POL-00` – `POL-07`, degli obiettivi `OBJ-01` – `OBJ-06` e della SoA (`soa-iso27001-nis2.csv`).
- [ ] **Approvazione Piano Rischi (`ID.RA-06`):** Validazione di `reg-02-risk-register.csv` e delle eventuali eccezioni/controlli compensativi.
- [ ] **`9.3.3(b)` Eventuali esigenze di modifica al SGSI (Clausola 6.3):** `[Nessuna modifica strutturale richiesta / oppure specificare variazioni di perimetro, ruoli, processi o risorse con relativa pianificazione]`
- [ ] **Risorse e Budget:** `[es. Approvato budget per rinnovo hardware backup off-site / formazione / audit di certificazione]`
- [ ] **`9.3.3(a)` Decisioni sulle opportunità di miglioramento continuo per il prossimo anno:**
  1. `[Obiettivo 1 — es. Ridurre RTO medio dei server critici sotto le 2 ore]`
  2. `[Obiettivo 2 — es. Eseguire una simulazione tabletop annuale di incidente ransomware con il Referente CSIRT]`

---

* **Firma Organo di Amministrazione:** `___________________________`
* **Firma IT Manager / Referente CSIRT:** `___________________________`
