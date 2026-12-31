# 03-registers | Registri Operativi SGSI e NIS2 (CSV)

Questa cartella raccoglie i **7 registri vivi** del Sistema di Gestione della Sicurezza delle Informazioni in formato **CSV** (separatore virgola, intestazioni in inglese), progettati per essere versionati in Git, visualizzati come tabelle su GitHub o importati in LibreOffice Calc / Excel / Obsidian.

## Elenco dei 7 Registri

| File | Scopo Operativo | Frequenza Aggiornamento | Rif. ISO 27001 / ACN Allegato 1 |
| :--- | :--- | :--- | :--- |
| **[`reg-01-critical-assets.csv`](reg-01-critical-assets.csv)** | Censimento di server, hypervisor, apparati di rete, servizi critici, VLAN, perimetro NIS2 e obiettivi **RPO/RTO**. | Continuo (a ogni cambio) + **Export trimestrale/annuale** | `A.5.9` / `GV.OC-04`, `ID.AM-01`, `ID.AM-02` |
| **[`reg-02-risk-register.csv`](reg-02-risk-register.csv)** | Valutazione dei rischi cyber (`inherent` vs `residual`), piano di trattamento, owner, scadenze ed eccezioni approvate. | **Almeno annuale** (superando il minimo biennale ACN `ID.RA-05`) + su cambi rilevanti / post-incidente | `Clause 6.1.2` / `GV.RM-03`, `ID.RA-05`, `ID.RA-06` |
| **[`reg-03-suppliers-inventory.csv`](reg-03-suppliers-inventory.csv)** | Inventario fornitori ICT e servizi cloud/SaaS rilevanti, stato clausole contrattuali/NDA, accessi remoti e flag **Portale ACN**. | Ad ogni onboarding/offboarding + **Entro 31 maggio** (Portale ACN) | `A.5.19–A.5.23` / `GV.SC-04`, `GV.SC-07`, `ID.AM-04` |
| **[`reg-04-security-incidents.csv`](reg-04-security-incidents.csv)** | Registro centralizzato incidenti (significativi e non), date T0, classificazione `IS-1/2/3`, protocolli CSIRT 24h/72h e GDPR. | Ad ogni evento/incidente di sicurezza | `A.5.24–A.5.27` / `RS.MA-01`, `RS.CO-02` |
| **[`reg-05-non-conformities-capa.csv`](reg-05-non-conformities-capa.csv)** | Registro **Non Conformità (NC)**, Azioni Correttive (CAPA) e azioni di miglioramento continuo. | Continuo (da audit, scansioni OpenVAS o anomalie operative) | `Clause 10.1`, `Clause 10.2` / `ID.IM-01` |
| **[`reg-06-training-awareness.csv`](reg-06-training-awareness.csv)** | Registro formazione Organo di Amministrazione (Art. 23), awareness dipendenti / *AI Literacy* (`POL-07`) e percentuale firme **`POL-00`**. | Ad ogni sessione formativa + **Riesame annuale** | `Clause 7.2`, `A.6.3` / `PR.AT-01`, Art. 23, Art. 4 AI Act |
| **[`reg-07-endpoint-fleet-inventory.csv`](reg-07-endpoint-fleet-inventory.csv)** | Inventario parco informatico e cespiti (PC, laptop, smartphone), assegnatari, cifratura disco, agent EDR/Wazuh e date di dismissione/wiping. | Continuo nel gestionale + **Export trimestrale / pre-audit** | `A.5.9`, `A.5.11`, `A.7.9`, `A.7.14`, `A.8.1` / `ID.AM-01`, `PR.DS-01`, `DE.CM-09` |

---

## Gestione Quotidiana vs. Export CSV (GLPI / Snipe-IT)

Mantenere manualmente un file CSV per decine di postazioni, ticket o apparati non è sostenibile nella gestione quotidiana. I file di questa cartella rappresentano il **formato standard di storicizzazione e consegna in audit**:

* **Parco Informatico e Asset (`reg-01`, `reg-07`):** Per l'operatività giornaliera è fortemente consigliato l'uso di un gestionale ITSM/Asset open-source come **GLPI** (con agent di inventario automatico) o **Snipe-IT**. I file `reg-01-critical-assets.csv` e `reg-07-endpoint-fleet-inventory.csv` vanno utilizzati come **export trimestrale o pre-audit** congelato e versionato, pronto da esibire a certificatori ISO 27001 e ispettori ACN.
* **Incidenti e Ticket (`reg-04`, `reg-05`):** Se l'organizzazione utilizza **GLPI** (o un altro sistema di ticketing/SOAR) per tracciare incidenti e azioni correttive, i rispettivi CSV fungono da vista di sintesi periodica per il Riesame della Direzione e gli audit.
* **Uso in [LibreOffice Calc](https://it.libreoffice.org/) (`.ods`):** Per i registri con calcoli (es. `reg-02-risk-register.csv`), in azienda è possibile importare i CSV in un foglio `.ods` privato con formule automatiche (`Probabilità × Impatto`) e formattazione condizionale, riesportando il CSV pulito ad ogni revisione approvata.

---

## Gestione del Perimetro Parziale: il Filtro `compliance_scope`

Nel contesto **NIS2 / D.Lgs. 138/2024**, gli obblighi ACN possono riguardare solo specifiche Business Unit o attività legate a determinati codici ATECO, mentre la certificazione **ISO/IEC 27001:2022** può coprire l'intera azienda.

Per evitare di duplicare i registri, i file `reg-01`, `reg-02`, `reg-03`, `reg-04` e `reg-07` includono le colonne `business_unit` e **`compliance_scope`**:

| Valore `compliance_scope` | Significato Operativo | Audit ISO 27001 | Ispezione ACN / Portale NIS2 |
| :--- | :--- | :---: | :---: |
| **`ISO+NIS2`** | Asset, rischio, fornitore o incidente appartenente direttamente all'attività/ATECO soggetto a NIS2. | Sì | **Sì** |
| **`Shared-NIS2`** | Infrastruttura o servizio condiviso (es. Active Directory, Firewall, Backup, M365) che supporta *anche* la parte NIS2 (incluso per dipendenza). | Sì | **Sì** |
| **`ISO-Only`** | Attività, endpoint o fornitori completamente segregati dal perimetro NIS2, gestiti esclusivamente nel SGSI ISO 27001. | Sì | **No** *(esclusi dal perimetro ACN)* |

> **Nota sulla sanitizzazione:** Tutti i CSV di questo repository contengono righe di esempio sanitizzate con indirizzi IP privati/di documentazione e domini `.example`. Prima dell'uso in produzione, sostituiscile con i dati reali all'interno di un repository privato o di un archivio aziendale protetto.
