## Descrizione della Modifica
<!-- Descrivi brevemente cosa aggiunge, corregge o aggiorna questa PR -->

## Tipo di Modifica
- [ ] Nuova policy / procedura / template
- [ ] Aggiornamento normativo (ISO/IEC 27001:2022, D.Lgs. 138/2024, Determinazioni ACN)
- [ ] Aggiornamento guida tecnica (`04-technical-bridge/`)
- [ ] Correzione errori, link o coerenza SoA / CSV

## Checklist Anti-Leak e Qualità (Obbligatoria)
- [ ] **Nessun dato sensibile aziendale:** nessun IP pubblico reale, dominio reale (usare solo `.example`), nome di dipendente/cliente/fornitore reale, credenziale o log interno.
- [ ] **Naming convention:** tutti i file e le cartelle rispettano il formato `kebab-case`.
- [ ] **Frontmatter YAML:** `id`, `version`, `iso_27001_2022`, `nis2_ref` e `related_docs` sono compilati e coerenti.
- [ ] **Codifica e fine riga:** file CSV salvati in `UTF-8` con fine riga `LF`.
- [ ] **Coerenza SoA:** eventuali nuovi documenti sono stati mappati in `00-isms-core/soa-iso27001-nis2.csv` (se applicabile).
