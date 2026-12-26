---
id: ISMS-CORE-03
title: Metodologia di Valutazione e Trattamento del Rischio (ISO 27001 & NIS2)
version: 1.0.0
status: draft
owner: IT Manager / Management
review_cycle: annual
last_updated: 2026-12-26
iso_27001_2022:
  - Clause 6.1.2
  - Clause 6.1.3
  - Clause 8.2
  - Clause 8.3
nis2_relevant: true
nis2_ref:
  - D.Lgs. 138/2024 Art. 23, Art. 24.2.a
  - Determinazione ACN 379907/2025 - Allegato 1 (GV.RM-03, ID.RA-05, ID.RA-06)
related_docs:
  - isms-scope.md
  - soa-iso27001-nis2.csv
  - ../03-registers/reg-01-critical-assets.csv
  - ../03-registers/reg-02-risk-register.csv
---

# Metodologia di Valutazione e Trattamento del Rischio

## 1. Scopo e Frequenza
Questo documento definisce i criteri oggettivi e ripetibili per identificare, valutare e trattare i rischi per la sicurezza delle informazioni all'interno di `../03-registers/reg-02-risk-register.csv`, in conformità alle **Clausole 6.1.2 e 6.1.3 della ISO/IEC 27001:2022** e alle misure **ACN (`GV.RM-03`, `ID.RA-05`, `ID.RA-06`)**.

* **Frequenza:** Almeno **annuale** in vista del Riesame della Direzione (Clausole 8.2 e 9.3 ISO 27001, superando il requisito minimo biennale ACN `ID.RA-05`), oppure in via straordinaria a seguito di incidenti significativi (`IS-1/2/3`), nuovi servizi critici o modifiche infrastrutturali rilevanti.
* **Perimetro:** Si applica a tutti gli asset censiti in `reg-01` e `reg-07`, distinguendo tramite la colonna `compliance_scope` i rischi **`ISO+NIS2`**, **`Shared-NIS2`** e **`ISO-Only`**.

---

## 2. Scale di Valutazione (Matrice 5×5)

Il punteggio di rischio è calcolato come: **Rischio = Probabilità (`L`) × Impatto (`I`)** (valore da `1` a `25`).
* **Rischio Inerente (`inherent_score`):** valutato **in assenza** dei controlli di mitigazione pianificati o esistenti.
* **Rischio Residuo (`residual_score`):** rivalutato **dopo** l'applicazione dei controlli tecnici e organizzativi.

### 2.1 Scala di Probabilità (`inherent_likelihood`)

| Valore | Livello | Frequenza Attesa | Criterio di Esposizione (*Inherent* — senza controlli) |
| :---: | :--- | :--- | :--- |
| **1** | **Molto Bassa** | < 1 volta ogni 10 anni | Asset completamente isolato (air-gapped / offline), nessuna esposizione esterna, minaccia puramente teorica (es. attacco fisico mirato in sala server chiusa senza accesso esterno). |
| **2** | **Bassa** | 1 volta ogni 3–5 anni | Asset solo interno (`VLAN 20/70`), raggiungibile solo da personale autenticato; richiede competenze avanzate o accesso fisico/locale (es. abuso privilegiato interno o guasto hardware raro). |
| **3** | **Media** | 1 volta ogni 1–3 anni | Asset interno raggiungibile da più utenti o VPN, oppure esposto parzialmente; minaccia nota nel settore (es. errore umano di configurazione, furto laptop aziendale in trasferta). |
| **4** | **Alta** | ≥ 1 volta all'anno | Asset esposto su Internet (`WAN`/`DMZ`), servizi email/cloud o endpoint utenti soggetti a minacce quotidiane (es. campagne phishing/ransomware, credenziali senza MFA, vulnerabilità note non patchate). |
| **5** | **Molto Alta** | Più volte all'anno / Mensile | Esposizione diretta e priva di difese su servizi critici o software End-of-Life (es. RDP/SMB esposto su WAN, assenza di backup/antimalware, vulnerabilità critiche *CISA KEV* attivamente sfruttate). |

---

### 2.2 Scala di Impatto (`inherent_impact`)

> **Regola di calcolo (Worst-Case):** Se uno scenario colpisce più dimensioni contemporaneamente, si assegna il **punteggio più alto** tra le quattro colonne.

| Valore | Livello | Operatività e Servizi (NIS2) | Impatto Economico *(esempio PMI — adattare al fatturato)* | Conformità e Dati | Reputazione e Terzi |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **1** | **Trascurabile** | Nessun fermo o rallentamento impercettibile (< 1h su sistemi non critici). | < € 1.000 | Nessuna violazione normativa; soli dati *Pubblici* o *Interni* non sensibili. | Nessun impatto esterno; gestito internamente. |
| **2** | **Minore** | Disservizio breve (1–4h) su singola postazione o servizio secondario `ISO-Only`. | € 1.000 – € 5.000 | Lieve deviazione da policy interna; nessuna notifica ACN o GDPR richiesta. | Segnalazione isolata di un singolo cliente/fornitore senza conseguenze contrattuali. |
| **3** | **Moderato** | Fermo parziale (4–8h) di un servizio rilevante, recuperabile entro l'RTO target. | € 5.000 – € 25.000 | Perdita di dati *Interni/Riservati* circoscritta; possibile notifica GDPR senza impatti gravi, sotto soglia `IS-3`. | Lamentele formali di clienti/partner o ritardi su consegne/commesse. |
| **4** | **Grave** | Fermo prolungato (> RTO) di servizi critici (`ISO+NIS2` / `Shared-NIS2`) o **incidente significativo NIS2 (`IS-1`, `IS-2`, `IS-3`)**. | € 25.000 – € 100.000 | **Notifica obbligatoria CSIRT Italia (24h/72h)** e/o Data Breach GDPR al Garante; perdita dati *Riservati/Critici*. | Danno d'immagine nel settore, penali contrattuali o perdita di clienti chiave. |
| **5** | **Catastrofico** | Blocco totale dell'operatività aziendale per più giorni (es. ransomware diffuso con compromissione backup). | > € 100.000 *(o > 5% fatturato annuo)* | Gravi sanzioni amministrative **ACN (D.Lgs. 138/2024)** / GDPR, contenziosi legali o perdita irreparabile di dati critici. | Risonanza mediatica negativa, perdita di certificazioni o compromissione della continuità aziendale. |

---

## 3. Soglie di Accettazione e Trattamento (`ID.RA-06`)

| Punteggio (`L × I`) | Fascia | Decisione Obbligatoria | Approvazione Richiesta |
| :---: | :--- | :--- | :--- |
| **1 – 6** | **Basso (Accettabile)** | Rischio accettabile. Monitoraggio ordinario. | IT Manager |
| **8 – 12** | **Medio (Attenzione)** | Pianificare mitigazione entro 3–6 mesi oppure documentare accettazione motivata. | IT Manager / Direzione |
| **15 – 25** | **Alto / Critico (Inaccettabile)** | **Trattamento obbligatorio e prioritario** con piano di mitigazione, owner e scadenza definita in `reg-02-risk-register.csv`. | **Organo di Amministrazione** |

### Strategie di Trattamento (`treatment_strategy`)
1. **`Mitigate` (Mitigare):** Applicare controlli tecnici/organizzativi (collegati alla SoA `soa-iso27001-nis2.csv` e alle guide in `04-technical-bridge/`) fino a portare il `residual_score` ≤ 6.
2. **`Accept` (Accettare):** Accettare formalmente il rischio residuo (o un'eccezione temporanea con controlli compensativi), previa firma dell'Organo di Amministrazione.
3. **`Transfer` (Trasferire):** Ridurre l'impatto finanziario/operativo tramite polizza cyber o esternalizzazione a fornitori certificati (`POL-06`).
4. **`Avoid` (Evitare):** Eliminare l'attività, il servizio esposto o il software EOL che genera il rischio.
