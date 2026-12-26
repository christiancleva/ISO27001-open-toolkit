---
id: NIS2-OVL-02
title: Calendario Obblighi Portale ACN e Organo di Amministrazione (Art. 23)
version: "1.0.0"
status: draft
owner: Management / CSIRT Referent
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - A.5.1
  - A.5.2
  - A.5.4
  - A.5.31
  - A.6.3
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 7, Art. 23, Art. 30"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.PO, PR.AT-01)"
  - "Determinazione ACN 314287/2026 (Piattaforma Digitale ACN)"
related_docs:
  - "../00-isms-core/raci-governance-matrix.md"
  - "../01-policies/pol-01-information-security.md"
  - "nis2-gap-analysis-checklist.md"
---

# Calendario Obblighi Portale ACN e Organo di Amministrazione

Questo documento raccoglie le scadenze cicliche sul **Portale ACN** e gli obblighi in capo all'**Organo di Amministrazione e Direttivo** (Art. 23, D.Lgs. 138/2024) per i **Soggetti Importanti**, fornendo una traccia verificabile in fase di audit o ispezione.

---

## 1. Calendario Annuale a Regime (Portale ACN)

Scadenze disciplinate dal **D.Lgs. 138/2024** e dalla **Determinazione ACN 314287/2026**:

| Finestra Temporale | Adempimento sul Portale ACN | Riferimento | Owner | Evidenza da Conservare |
| :--- | :--- | :--- | :--- | :--- |
| **1° gennaio – 28 febbraio** | **Registrazione / Dichiarazione annuale**<br>Obbligatoria per i nuovi soggetti. Per i soggetti già in elenco NIS, richiesta **solo in caso di variazioni** rispetto alla dichiarazione precedente (dati societari, settori, recapiti). | Art. 7 D.Lgs. 138/2024<br>Art. 11 Det. 314287/2026 | Punto di Contatto | Ricevuta PDF portale ACN / Verbale verifica assenza variazioni |
| **15 aprile – 31 maggio** | **Aggiornamento annuale delle informazioni**<br>Aggiornamento obbligatorio di: dati identificativi, Punto di Contatto e sostituto, componenti Organo di Amministrazione, servizi UE, **spazio di indirizzamento IP pubblico e nomi a dominio**, elenco **fornitori rilevanti**. | Art. 16 Det. 314287/2026 | Punto di Contatto + SysAdmin | Esportazione scheda ACN + allineamento con `reg-01-critical-assets.csv` e `reg-03-suppliers-inventory.csv` |
| **1° maggio – 30 giugno** | **Categorizzazione attività e servizi**<br>Trasmissione o aggiornamento annuale dell'elenco delle attività e dei servizi categorizzati. | Art. 30 D.Lgs. 138/2024<br>Art. 20 Det. 314287/2026 | Punto di Contatto + Management | Elenco definitivo trasmesso su portale ACN |
| **Entro 31 dicembre** *(anno di ingresso)* | **Designazione Referente CSIRT (e sostituti)**<br>Per i nuovi soggetti inseriti nell'elenco NIS nell'anno in corso. Consigliata la nomina di almeno un sostituto per garantire copertura H24/ferie. | Art. 7 Det. 314287/2026 | Punto di Contatto | Conferma nomina sul Portale ACN + aggiornamento `raci-governance-matrix.md` |

> **Nota operativa (Aggiornamento continuo):** Eventuali variazioni rilevanti (es. cambio Punto di Contatto, sostituzione Referente CSIRT o modifiche sostanziali ai recapiti) vanno comunicate tempestivamente sul portale senza attendere la finestra annuale successiva.

---

## 2. Obblighi dell'Organo di Amministrazione (Art. 23, D.Lgs. 138/2024)

L'Art. 23 introduce una **responsabilità diretta** degli organi di amministrazione e direttivi (CdA / Amministratore Unico). Di seguito gli adempimenti minimi e le evidenze documentali necessarie per dimostrarli:

| Obbligo Normativo (Art. 23) | Requisito Operativo (ACN 379907/2025) | Frequenza | Evidenza di Audit |
| :--- | :--- | :--- | :--- |
| **Approvazione misure di gestione rischi** *(Art. 23, c. 1, lett. a)* | Approvare formalmente le policy di sicurezza (`01-policies/`), il Registro dei Rischi (`reg-02-risk-register.csv`) e il piano di attuazione delle misure Art. 24. | Iniziale + Annuale (`GV.PO-01`, `GV.PO-02`) | Verbale CdA / Delibera firmata + stato `approved` nel frontmatter YAML |
| **Sovrintendenza all'attuazione** *(Art. 23, c. 1, lett. b)* | Monitorare lo stato di avanzamento della compliance NIS2 (Art. 7 e Capo IV), i risultati dei test di restore, gli audit interni e gli incidenti rilevati. | Almeno annuale *(consigliato semestrale)* | Verbale di Riesame della Direzione (ISO 27001 Clausola 9.3) |
| **Formazione obbligatoria del Management** *(Art. 23, c. 2, lett. a)* | I componenti dell'Organo di Amministrazione devono seguire formazione specifica su rischi cyber, pratiche di gestione e impatto sui servizi. | Iniziale + Periodica (`PR.AT-01`) | Attestati nominali di partecipazione e superamento |
| **Formazione periodica dei dipendenti** *(Art. 23, c. 2, lett. b)* | Approvare il piano di formazione aziendale e promuovere sessioni periodiche di awareness per tutto il personale. | Annuale (`PR.AT-01`) | Piano di formazione approvato + **Registro dipendenti formati** (contenuti, date, verifiche) |

---

## 3. Checklist Annuale di Governance (Riesame Direzione)

Da completare ogni anno in occasione del Riesame della Direzione e prima delle finestre ACN di aprile–giugno:

- [ ] Verificata la necessità di aggiornamento della dichiarazione annuale ACN (**entro 28 febbraio**).
- [ ] Aggiornati l'elenco degli **IP pubblici**, dei **nomi a dominio** e dei **fornitori rilevanti** da caricare sul portale ACN (**15 aprile – 31 maggio**).
- [ ] Riesaminate e riapprovate dall'Organo di Amministrazione le policy in `01-policies/` (`GV.PO-02`).
- [ ] Verificati gli attestati di formazione dell'Organo di Amministrazione e aggiornato il registro formazione dipendenti (`PR.AT-01`).
- [ ] Confermata la reperibilità del **Referente CSIRT** e del relativo sostituto sul portale ACN.
- [ ] Riesaminati i risultati dell'ultimo test di restore (`proc-02`) e delle scansioni di vulnerabilità periodiche.
