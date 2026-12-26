# 99-templates | Template Operativi e Documentali SGSI

Questa cartella raccoglie i **5 template standard** del toolkit per creare nuove policy/procedure coerenti con il frontmatter YAML e per produrre le evidenze formali richieste da **ISO/IEC 27001:2022/Amd 1:2024** e **NIS2 (D.Lgs. 138/2024)**.

## Elenco dei Template

| File | Scopo Operativo | Rif. ISO/IEC 27001:2022 | Rif. NIS2 / ACN Allegato 1 |
| :--- | :--- | :--- | :--- |
| **[`template-policy.md`](template-policy.md)** | Modello base con frontmatter YAML per redigere nuove policy aziendali (da collocare in `../01-policies/`). | `Clause 5.2`, `Clause 7.5`, `A.5.1` | `GV.PO-01`, `GV.PO-02` |
| **[`template-procedure.md`](template-procedure.md)** | Modello base con frontmatter YAML per redigere nuove procedure operative (da collocare in `../02-procedures/`). | `Clause 7.5`, `Clause 8.1`, `A.5.37` | Copertura operativa Allegato 1 |
| **[`template-internal-audit-report.md`](template-internal-audit-report.md)** | Rapporto di Audit Interno completo di programma di audit (`9.2.2`), verifica Clausole 4–10 + `Amd 1:2024`, campionamento Annex A e rilievi collegati a `reg-05`. | `Clause 9.2` | `ID.IM-01` *(Art. 23, Art. 24)* |
| **[`template-management-review.md`](template-management-review.md)** | Verbale di Riesame della Direzione con tutti gli input obbligatori (`9.3.2(a–g)`), tabella KPI allineata a `OBJ-01..06` e delibere (`9.3.3` / Art. 23). | `Clause 6.3`, `Clause 9.1`, `Clause 9.3` | `GV.PO-02`, `ID.IM-01` *(Art. 23)* |
| **[`template-supplier-security-questionnaire.md`](template-supplier-security-questionnaire.md)** | Questionario di qualifica sicurezza (14 domande) per fornitori ICT critici privi di ISO 27001 / SOC 2, allegato a `PROC-03`. | `A.5.19` – `A.5.22` | `GV.SC-04`, `GV.SC-07` *(Art. 24.2.d)* |

---

## Regole di Utilizzo e Archiviazione

1. **Non sovrascrivere i template:** duplica sempre il file di partenza mantenendo intatti i file `template-*.md`.
2. **Naming convention per le istanze compilate:**
   * Nuove policy/procedure: `pol-08-<nome>.md` (in `01-policies/`), `proc-06-<nome>.md` (in `02-procedures/`).
   * Evidenze di audit e riesami: `YYYY-MM-DD-internal-audit-report.md`, `YYYY-MM-DD-management-review.md`, `YYYY-MM-DD-supplier-<nome>.md`.
3. **Protezione dati riservati (Anti-Leak):** i verbali compilati, i rapporti di audit reali e i questionari firmati dai fornitori devono essere archiviati esclusivamente in un **repository privato aziendale** o nella cartella `private/` (già esclusa dal `.gitignore`).
