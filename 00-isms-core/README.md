# 00-isms-core | Governance Core SGSI (ISO/IEC 27001:2022 & NIS2)

Questa cartella contiene i **5 documenti fondanti** del Sistema di Gestione della Sicurezza delle Informazioni (SGSI). Rappresentano il punto di partenza obbligatorio per qualsiasi audit di certificazione **ISO/IEC 27001:2022** (Clausole 4, 5 e 6) e per dimostrare la governance richiesta dal **D.Lgs. 138/2024 (NIS2)** e dalla **Determinazione ACN 379907/2025**.

## Elenco dei Documenti Core

| File | Scopo Operativo | Rif. ISO/IEC 27001:2022 | Rif. NIS2 / ACN Allegato 1 |
| :--- | :--- | :--- | :--- |
| **[`isms-scope.md`](isms-scope.md)** | Definisce il perimetro organizzativo, fisico e tecnologico del SGSI, distinguendo i sistemi rilevanti NIS2 (`ISO+NIS2` / `Shared-NIS2`) dal perimetro `ISO-Only`. | `Clause 4.1–4.3`, `A.5.31` | `GV.OC-04` *(Art. 24)* |
| **[`raci-governance-matrix.md`](raci-governance-matrix.md)** | Assegna ruoli e responsabilità senza sovrapposizioni `A/R` (Organo di Amministrazione, Punto di Contatto ACN, Referente CSIRT, SysAdmin, DPO, Fornitori). | `Clause 5.3`, `A.5.2`, `A.5.3` | `GV.RR-02` *(Art. 23, Art. 25)* |
| **[`risk-assessment-methodology.md`](risk-assessment-methodology.md)** | Stabilisce i criteri oggettivi della matrice 5×5 (Probabilità *Inherent*, Impatto su 4 dimensioni con regola *worst-case* e soglie di accettazione) usati in `reg-02-risk-register.csv`. | `Clause 6.1.2`, `Clause 6.1.3`, `Clause 8.2–8.3` | `GV.RM-03`, `ID.RA-05`, `ID.RA-06` *(Art. 23, Art. 24.2.a)* |
| **[`soa-iso27001-nis2.csv`](soa-iso27001-nis2.csv)** | **Dichiarazione di Applicabilità (SoA):** mappa tutti i **93 controlli Annex A** sulle 37 misure base ACN, collegando ogni controllo alle policy (`01-policies/`), procedure (`02-procedures/`), registri (`03-registers/`) e guide tecniche (`04-technical-bridge/`). | `Clause 6.1.3.d` | Copertura trasversale Allegato 1 *(37 misure)* |
| **[`isms-objectives-and-kpis.md`](isms-objectives-and-kpis.md)** | Formalizza gli obiettivi annuali di sicurezza delle informazioni e i relativi KPI misurabili (MFA, restore test, patching SLA, triage CSIRT, formazione, cifratura endpoint). | `Clause 6.2`, `Clause 9.1` | `GV.PO-01`, `ID.IM-01` *(Art. 23, Art. 24)* |

---

## Nota di Riconciliazione ACN (37/37 Misure di Base)

La Dichiarazione di Applicabilità (`soa-iso27001-nis2.csv`) mappa i 93 controlli dell'**Annex A** della ISO/IEC 27001:2022, coprendo direttamente **35 delle 37 misure di base** dell'Allegato 1 (Determinazione ACN 379907/2025).

Le restanti **2 misure** non compaiono nella SoA perché nella norma ISO/IEC 27001:2022 appartengono ai **requisiti di sistema (Clausola 6.1)** e non all'Annex A, e sono integralmente coperte dai seguenti documenti core:

| Misura ACN Allegato 1 | Rif. ISO/IEC 27001:2022 | Copertura nel Toolkit |
| :--- | :--- | :--- |
| **`GV.RM-03`** *(Criteri e processi di gestione del rischio cyber)* | `Clause 6.1.2`, `Clause 8.2` | [`risk-assessment-methodology.md`](risk-assessment-methodology.md) |
| **`ID.RA-06`** *(Definizione e approvazione del piano di trattamento rischi)* | `Clause 6.1.3`, `Clause 8.3` | [`risk-assessment-methodology.md`](risk-assessment-methodology.md) + [`../03-registers/reg-02-risk-register.csv`](../03-registers/reg-02-risk-register.csv) |

> **Totale copertura verificabile in audit:** `35` (Annex A / SoA) + `2` (Clausola 6.1 / Gestione Rischi) = **37 / 37 misure ACN Allegato 1**.

---

## Ordine Consigliato di Compilazione

1. **`isms-scope.md`:** Definisci sedi, Business Unit, codici ATECO soggetti a NIS2 ed eventuali esclusioni motivate.
2. **`raci-governance-matrix.md`:** Inserisci i nominativi reali per Direzione, Punto di Contatto ACN, Referente CSIRT (e Sostituto) e DPO.
3. **`risk-assessment-methodology.md`:** Adatta le fasce di impatto economico alla soglia di materialità della tua azienda, poi popola `../03-registers/reg-02-risk-register.csv`.
4. **`soa-iso27001-nis2.csv`:** Valida l'applicabilità (`Yes` / `No` con giustificazione) dei 93 controlli e aggiorna la colonna `status` man mano che implementi le misure, approvandola formalmente in sede di **Riesame della Direzione** (`../99-templates/template-management-review.md`).
   > **Nota pre-Audit Stage 1 (Controlli `TBD`):** Nel template della SoA sono presenti **6 controlli** impostati intenzionalmente su `TBD` (`A.8.4`, `A.8.11`, `A.8.25`, `A.8.28`, `A.8.29`, `A.8.30`, relativi a sviluppo software e data masking). Prima di qualsiasi audit di certificazione (Stage 1), **tutti i valori `TBD` devono essere risolti in `Yes` oppure `No`** con relativa giustificazione oggettiva nella colonna `justification`.

5. **`isms-objectives-and-kpis.md`:** Definisci i target annuali dei KPI da monitorare e presentare al Riesame della Direzione.
