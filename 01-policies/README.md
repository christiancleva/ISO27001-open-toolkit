# 01-policies | Suite Policy SGSI (ISO/IEC 27001:2022 & NIS2)

Questa cartella contiene l'intero corpus delle politiche di sicurezza informatica dell'organizzazione, progettato secondo un approccio **"7+1"** (*1 Regolamento Dipendenti `POL-00` + 7 Policy Core `POL-01`–`POL-07`*).

## Perché 7 Policy Core invece di 30–40 documenti?

La norma **ISO/IEC 27001:2022** (Clausola 5.2 e controllo `A.5.1`) non richiede un numero minimo di file, ma politiche proporzionate al contesto, effettivamente applicate e riesaminate.
Allo stesso tempo, la normativa **NIS2** (**Art. 23 D.Lgs. 138/2024** e **ACN Det. 379907/2025 — `GV.PO-01`, `GV.PO-02`**) impone all'Organo di Amministrazione di **approvare e riesaminare formalmente ogni policy almeno una volta all'anno**.

Accorpare i requisiti per dominio operativo in **7 policy core** (inclusa la governance dedicata all'Intelligenza Artificiale) elimina le ridondanze tipiche dei vecchi toolkit ISO 27001:2013 (es. policy separate per PC, laptop, cellulari, BYOD e telelavoro), mantenendo il **100% di copertura** dei controlli Annex A, delle **37 misure di base ACN Allegato 1** e dei presidi PMI per **EU AI Act / Legge 132/2025** con un carico di manutenzione sostenibile.

---

## Il Regolamento Base Dipendenti (`POL-00`)

| ID | File | Destinatari | Scopo Pratico |
| :--- | :--- | :--- | :--- |
| **POL-00** | [`pol-00-acceptable-use-employees.md`](pol-00-acceptable-use-employees.md) | **Tutti i dipendenti, collaboratori e stagisti** | Estratto operativo, chiaro e non tecnico, pronto da consegnare in fase di onboarding e far firmare per presa visione. |

**Perché sta come `POL-00` separatamente:**
Le 7 policy core sono rivolte a Direzione, IT Manager, SysAdmin, DPO e Auditor. Consegnare documenti tecnici con riferimenti a VLAN, GPO o CVE a personale amministrativo o commerciale riduce l'efficacia della formazione. **`POL-00`** costituisce il regolamento di ingresso per tutto il personale (password, MFA, email, divieto di cloud personali e *Shadow AI* con rinvio a `POL-07`, scrivania pulita, telelavoro e segnalazione immediata di phishing) e include il **modulo di firma per l'ufficio HR** (evidenza diretta per `A.5.10`, `A.6.2`, `A.6.8` e `PR.AT-01`).

---

## Le 7 Policy Core (Governance, IT e IA)

| ID | File | Ambito Operativo | Controlli ISO 27001:2022 Principali | Misure ACN Allegato 1 / Normativa |
| :--- | :--- | :--- | :--- | :--- |
| **POL-01** | [`pol-01-information-security.md`](pol-01-information-security.md) | Governance SGSI, gestione rischi, classificazione dati, crittografia, sicurezza fisica, formazione e smaltimento | `Clause 5.2`, `A.5.1`, `A.5.4`, `A.5.12`, `A.5.31`, `A.6.2–A.6.3`, `A.7.1`, `A.7.14`, `A.8.24` | `GV.PO-01/02`, `GV.RM-03`, `GV.RR-04`, `PR.AT-01`, `PR.AA-06`, `PR.DS-01/02` *(Art. 23, 24.2.a/g/h)* |
| **POL-02** | [`pol-02-access-control-and-iam.md`](pol-02-access-control-and-iam.md) | Ciclo di vita identità, separazione account admin, minimo privilegio, password, MFA, accesso remoto e USB | `A.5.3`, `A.5.11`, `A.5.15–A.5.18`, `A.6.7`, `A.7.7`, `A.7.9–A.7.10`, `A.8.2–A.8.3`, `A.8.5`, `A.8.18` | `PR.AA-01`, `PR.AA-03`, `PR.AA-05`, `PR.IR-01`, `PR.DS-01` *(Art. 24.2.i/l)* |
| **POL-03** | [`pol-03-backup-and-business-continuity.md`](pol-03-backup-and-business-continuity.md) | Strategia 3-2-1-1-0, backup immutabili (PBS e/o Veeam/M365), RPO/RTO, BCP/DRP e test di restore | `A.5.29`, `A.5.30`, `A.8.6`, `A.8.13`, `A.8.14` | `PR.DS-11`, `ID.IM-04`, `RC.RP-01` *(Art. 24.2.c)* |
| **POL-04** | [`pol-04-incident-management-csirt.md`](pol-04-incident-management-csirt.md) | Rilevamento continuo, logging centralizzato, NTP, triage `IS-1/IS-2/IS-3` e notifiche CSIRT Italia (24h/72h/1 mese) | `A.5.5`, `A.5.24–A.5.28`, `A.6.8`, `A.8.15–A.8.17` | `DE.CM-01`, `PR.PS-04`, `RS.MA-01`, `RS.CO-02` *(Art. 24.2.b, Art. 25)* |
| **POL-05** | [`pol-05-vulnerability-and-patching.md`](pol-05-vulnerability-and-patching.md) | Scansioni OpenVAS, bollettini CSIRT Italia, SLA patching, hardening, EDR/antimalware, segmentazione VLAN e sviluppo sicuro | `A.5.6–A.5.7`, `A.8.1`, `A.8.7–A.8.9`, `A.8.19–A.8.22`, `A.8.25`, `A.8.31–A.8.32`, `A.8.34` | `ID.RA-01`, `ID.RA-08`, `PR.PS-02`, `PR.PS-06`, `PR.IR-01`, `DE.CM-09` *(Art. 24.2.e/f/g)* |
| **POL-06** | [`pol-06-supply-chain-security.md`](pol-06-supply-chain-security.md) | Censimento fornitori ICT e cloud/SaaS, valutazione rischio, clausole contrattuali/NDA e accessi remoti di terze parti | `A.5.19–A.5.23`, `A.6.6`, `A.7.6`, `A.8.30` | `GV.SC-01/02/04/05/07`, `ID.AM-04` *(Art. 24.2.d)* |
| **POL-07** | [`pol-07-ai-governance-and-acceptable-use.md`](pol-07-ai-governance-and-acceptable-use.md) | Governance IA, Matrice Semaforo dati nei prompt, divieto Shadow AI, qualifica fornitori IA, Human-in-the-Loop e *AI Literacy* | `A.5.10`, `A.5.12`, `A.5.23`, `A.5.31–A.5.32`, `A.5.34`, `A.6.3`, `A.8.12` | `GV.PO-01`, `GV.SC-01`, `ID.AM-04`, `PR.AT-01`, `PR.DS-01` *(EU AI Act Art. 4/5/50, L. 132/2025, GDPR)* |

---

## Ciclo di Vita e Approvazione (`GV.PO-01`, `GV.PO-02`)

1. **Personalizzazione:** Sostituire i segnaposto tra parentesi quadre (`[Nome Azienda]`, `[security@azienda.example]`, ecc.) e allineare i riferimenti ai sistemi reali.
2. **Approvazione Formale (Art. 23):** Sottoporre le policy all'Organo di Amministrazione, aggiornare il campo YAML da `status: draft` a `status: approved` e archiviare la delibera/verbale.
3. **Distribuzione:** Consegnare `POL-00` a tutto il personale raccogliendo le firme; rendere accessibili `POL-01`–`POL-07` a IT, Referente CSIRT, DPO e Management.
4. **Riesame Annuale:** Riesaminare e riapprovare le policy **almeno una volta l'anno** (o in seguito a incidenti significativi / modifiche infrastrutturali), in coerenza con `../05-nis2-italy-overlay/acn-obligations-calendar.md`.
