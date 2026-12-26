# 05-nis2-italy-overlay | Modulo Delta NIS2 (Italia)

Questa cartella contiene esclusivamente il **"delta" normativo italiano** necessario per allineare un Sistema di Gestione della Sicurezza delle Informazioni (SGSI) basato su **ISO/IEC 27001:2022** agli obblighi della **Direttiva NIS2** per i **Soggetti Importanti**.

**Riferimenti normativi applicabili:**
* **D.Lgs. 138/2024** (recepimento italiano della Direttiva UE 2022/2555 — Art. 7, 23, 24, 25, 30).
* **Determinazione ACN 379907/2025** (applicabile dal 15 gennaio 2026):
  * **Allegato 1:** 37 misure di sicurezza di base per i Soggetti Importanti.
  * **Allegato 3:** 3 fattispecie di incidenti significativi di base (`IS-1`, `IS-2`, `IS-3`).
* **Determinazione ACN 314287/2026** (calendario annuale e adempimenti sulla piattaforma digitale ACN).

> **Nota di perimetro:** Se l'organizzazione adotta questo toolkit solo per la certificazione **ISO/IEC 27001:2022** senza rientrare nel perimetro NIS2, questa cartella può essere ignorata. Le misure aggiuntive per i **Soggetti Essenziali** (Allegati 2 e 4, inclusa la fattispecie `IS-4`) non sono incluse nella `v1.0.0`.

---

## Il "Delta" tra ISO/IEC 27001:2022 e NIS2 (Italia)

La ISO/IEC 27001:2022 copre già circa il **75–80%** dei requisiti tecnici e organizzativi richiesti dall'Art. 24 del D.Lgs. 138/2024 (mappati nella SoA centrale `../00-isms-core/soa-iso27001-nis2.csv`). Tuttavia, la normativa NIS2 italiana introduce **4 obblighi specifici** che lo standard ISO non prevede:

| Area | Cosa richiede ISO/IEC 27001:2022 | Cosa aggiunge il "Delta" NIS2 / ACN (Italia) | File di riferimento |
| :--- | :--- | :--- | :--- |
| **Controlli obbligatori** | I 93 controlli Annex A sono selezionabili e giustificabili in base al rischio (SoA). | Le **37 misure di base dell'Allegato 1** sono **obbligatorie** per tutti i Soggetti Importanti, con scadenze e frequenze minime definite. | `nis2-gap-analysis-checklist.md` |
| **Governance & Responsabilità** | Leadership e impegno generico della Direzione (Clausola 5). | **Responsabilità diretta** dell'Organo di Amministrazione (Art. 23), approvazione formale delle misure e **formazione obbligatoria** del management. | `acn-obligations-calendar.md` |
| **Adempimenti verso l'Autorità** | Nessun portale nazionale o invio periodico obbligatorio. | Finestre annuali tassative sul **Portale ACN** (dichiarazione, aggiornamento IP/domini/fornitori, categorizzazione servizi, nomina Referente CSIRT). | `acn-obligations-calendar.md` |
| **Notifica Incidenti** | Gestione interna e comunicazione agli stakeholder secondo necessità (`A.5.24–A.5.26`). | Obbligo di notifica a **CSIRT Italia** entro **24h / 72h / 1 mese** (Art. 25) al verificarsi delle fattispecie `IS-1`, `IS-2` o `IS-3`. | `acn-significant-incidents-all3.md`<br>`form-csirt-notification-draft.md` |

---

## Guida ai File dell'Overlay

| File | Scopo Operativo | Quando usarlo |
| :--- | :--- | :--- |
| **[`nis2-gap-analysis-checklist.md`](nis2-gap-analysis-checklist.md)** | Checklist spuntabile sulle **37 misure di base** dell'Allegato 1 (funzioni *GV, ID, PR, DE, RS, RC*). | All'avvio del progetto per fotografare i gap rispetto ad ACN e durante gli audit interni annuali. |
| **[`acn-obligations-calendar.md`](acn-obligations-calendar.md)** | Scadenzario annuale del **Portale ACN** e riepilogo degli obblighi dell'Organo di Amministrazione (Art. 23). | Durante il Riesame della Direzione e prima delle finestre ACN di febbraio e aprile–giugno. |
| **[`acn-significant-incidents-all3.md`](acn-significant-incidents-all3.md)** | Mappatura tra le 3 fattispecie dell'Allegato 3 (`IS-1`, `IS-2`, `IS-3`) e gli alert reali di **Wazuh, Zabbix e firewall**. | In fase di configurazione del SIEM/monitoraggio e durante il **triage** di un evento sospetto. |
| **[`form-csirt-notification-draft.md`](form-csirt-notification-draft.md)** | Modulo operativo precompilato per raccogliere i dati di **Preallarme (24h)**, **Notifica (72h)** e **Relazione Finale (1 mese)**. | Subito dopo aver confermato T0 (incidente significativo), prima di inserire i dati sul portale CSIRT Italia. |

---

## Workflow Rapido di Adozione

1. **Verifica iniziale:** Compila `nis2-gap-analysis-checklist.md` e allinea lo stato nella SoA (`../00-isms-core/soa-iso27001-nis2.csv`).
2. **Pianifica le scadenze:** Inserisci a calendario le finestre ACN e gli adempimenti Art. 23 indicati in `acn-obligations-calendar.md`.
3. **Configura il rilevamento:** Usa `acn-significant-incidents-all3.md` insieme a `../04-technical-bridge/monitoring-wazuh-zabbix.md` per assicurarti che gli eventi `IS-1`, `IS-2` e `IS-3` generino alert visibili.
4. **Prepara la risposta:** Personalizza i dati fissi (Ragione Sociale, Referente CSIRT) in `form-csirt-notification-draft.md` così da averlo pronto all'uso in caso di emergenza.
