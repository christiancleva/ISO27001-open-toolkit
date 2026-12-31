---
id: POL-00
title: Regolamento di Uso Accettabile per Dipendenti e Collaboratori (AUP)
version: "1.0.0"
status: draft
owner: HR / IT Manager
review_cycle: annual
last_updated: 2026-12-31
iso_27001_2022:
  - A.5.10
  - A.5.11
  - A.5.14
  - A.5.17
  - A.6.2
  - A.6.3
  - A.6.4
  - A.6.7
  - A.6.8
  - A.7.7
  - A.7.9
  - A.7.10
  - A.8.19
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 24.2.g, Art. 24.2.i"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.PO-01, GV.RR-04, PR.AT-01, PR.AA-01, RS.MA-01)"
related_docs:
  - pol-01-information-security.md
  - pol-02-access-control-and-iam.md
  - pol-04-incident-management-csirt.md
  - pol-07-ai-governance-and-acceptable-use.md
  - ../02-procedures/proc-01-csirt-incident-workflow.md
---

# [POL-00] - Regolamento di Uso Accettabile (Dipendenti e Collaboratori)

## 1. Scopo e Destinatari
Questo regolamento raccoglie in modo semplice le **regole quotidiane di sicurezza informatica** per tutti i dipendenti, collaboratori e stagisti di `[Nome Azienda]`. Seguirle protegge il lavoro di tutti, i dati dei clienti e la continuità dell'azienda, in conformità a **ISO/IEC 27001:2022**, **D.Lgs. 138/2024 (NIS2)** e al quadro normativo vigente su privacy e Intelligenza Artificiale.

---

## 2. Regole Quotidiane di Sicurezza

### 2.1 Account, Password e MFA (`PR.AA-01`, `A.5.17`)
* **Account personali:** Le tue credenziali sono strettamente personali. **Non condividere mai** la tua password con colleghi, responsabili o tecnici (il Team IT non ti chiederà mai la password).
* **Password robuste:** Usa password lunghe (almeno **14 caratteri**), diverse per ogni servizio, salvandole nel password manager aziendale. Non scrivere mai password su post-it o file di testo in chiaro.
* **MFA obbligatoria:** Attiva e utilizza sempre l'autenticazione a più fattori (app TOTP / token) su email, VPN e servizi aziendali. **Non approvare mai** notifiche MFA che non hai richiesto tu.

### 2.2 Dispositivi Aziendali, Software e Supporti USB (`A.5.10`, `A.7.10`, `A.8.19`)
* **Uso lavorativo:** PC, laptop, smartphone e tablet aziendali sono strumenti di lavoro; un uso personale occasionale è tollerato solo se non compromette la sicurezza o l'operatività.
* **Divieto di installazione autonoma:** Non installare programmi, estensioni browser o app non autorizzate dal Team IT.
* **Chiavette USB e dispositivi personali:** Non collegare chiavette USB trovate, personali o di provenienza incerta ai PC aziendali. Non trasferire file aziendali su dispositivi personali (BYOD non autorizzato).

### 2.3 Email, Navigazione Internet e Servizi Cloud (`A.5.10`, `A.5.14`)
* **No Cloud Personali:** È vietato caricare documenti aziendali su account personali (es. Gmail, Dropbox, Google Drive, WeTransfer). Usa esclusivamente gli strumenti aziendali autorizzati (es. Microsoft 365 / file server).
* **Cautela su allegati e link:** Diffida di email con toni urgenti, richieste insolite di bonifici/credenziali o allegati inattesi (`.zip`, `.exe`, `.html`, documenti con macro), anche se sembrano provenire da colleghi o fornitori noti.

### 2.4 Uso Responsabile dell'Intelligenza Artificiale (IA) (`A.5.10`, `A.8.12`, `POL-07`)
* **Divieto di Shadow AI:** È vietato incollare o caricare dati aziendali riservati, dati personali di clienti/dipendenti (PII), credenziali, codici sorgente o documenti contrattuali su chat o piattaforme di Intelligenza Artificiale pubbliche/gratuite non approvate dall'azienda.
* **Strumenti approvati e regole operative:** Utilizza esclusivamente gli strumenti IA autorizzati dal Team IT, rispettando la classificazione dei dati (Matrice Semaforo) definita nella politica dedicata [`pol-07-ai-governance-and-acceptable-use.md`](pol-07-ai-governance-and-acceptable-use.md) (`POL-07`).
* **Verifica umana obbligatoria:** I contenuti generati da sistemi IA possono contenere errori o inesattezze (*allucinazioni*): controlla e valida sempre ogni testo, calcolo o codice prima di utilizzarlo o inviarlo a terzi.
* **Incidente da inserimento errato:** Se inserisci per errore dati riservati o personali in uno strumento IA non approvato, segnalalo immediatamente al Team IT (vedi Sezione 2.7).

### 2.5 Scrivania Pulita e Schermo Pulito (`A.7.7`)
* **Blocca sempre lo schermo:** Ogni volta che ti allontani dalla postazione — anche per pochi minuti — blocca il PC (`Win + L` su Windows, `Ctrl + Cmd + Q` su macOS).
* **Documenti cartacei:** Non lasciare documenti riservati (contratti, offerte, dati personali) incustoditi sulla scrivania o nei vassoi delle stampanti condivise; riponili in cassetti chiusi a chiave a fine giornata.

### 2.6 Lavoro da Remoto e Mobilità (`A.6.7`, `A.7.9`)
* **VPN obbligatoria:** Quando lavori fuori sede, accedi alle risorse aziendali esclusivamente tramite la **VPN aziendale con MFA**.
* **Reti Wi-Fi pubbliche:** Evita reti Wi-Fi aperte (hotel, aeroporti, bar); se necessario, usa l'hotspot del telefono aziendale o attiva immediatamente la VPN.
* **Custodia fisica:** Non lasciare mai laptop o smartphone aziendali incustoditi in auto, treno o luoghi pubblici; in caso di furto o smarrimento avvisa subito il Team IT.

### 2.7 Segnalazione Immediata di Phishing e Anomalie (`A.6.8`, `RS.MA-01`)
Se clicchi per errore su un link sospetto, apri un allegato strano, ricevi un'email di phishing, inserisci dati riservati in uno strumento IA non approvato o noti comportamenti anomali del PC:
1. **Non avere timore di segnalare:** Un errore segnalato subito è gestibile; un errore nascosto può bloccare l'intera azienda.
2. **Non spegnere né "ripulire" da solo il PC** (se sospetti un malware/ransomware, scollega solo il cavo di rete o il Wi-Fi).
3. **Avvisa immediatamente** il Team IT / Referente CSIRT:
   * **Email dedicata:** `[security@azienda.example]`
   * **Telefono / Emergenze:** `[+39 XXX XXXXXXX]`

---

## 3. Trasparenza sui Controlli di Sicurezza e Tutela della Privacy

In conformità all'**Art. 4 della Legge 300/1970 (Statuto dei Lavoratori)**, al **Regolamento (UE) 2016/679 (GDPR)** e alle **Linee guida del Garante Privacy del 1° marzo 2007** su posta elettronica e Internet, si informa il personale che i sistemi aziendali (workstation, rete, VPN, posta elettronica e servizi cloud) sono protetti da strumenti tecnici di sicurezza informatica (antimalware/EDR, firewall, SIEM/Wazuh e registrazione dei log di sistema).

* **Finalità esclusiva:** Tali strumenti operano esclusivamente per garantire la sicurezza delle informazioni, la continuità operativa, la difesa del patrimonio aziendale e l'adempimento degli obblighi di legge (D.Lgs. 138/2024 – NIS2). **Non sono in alcun modo finalizzati al controllo a distanza dell'attività lavorativa.**
* **Principio di gradualità e anonimato:** Il monitoraggio avviene in forma automatizzata e aggregata tramite alert di sicurezza; eventuali analisi puntuali sui log sono effettuate solo a fronte di anomalie tecniche, sospetti incidenti di sicurezza o violazioni accertate, nel rispetto dei principi di pertinenza e non eccedenza.
* **Informativa e utilizzabilità:** Il trattamento dei dati connesso ai sistemi di sicurezza è descritto nell'**Informativa Privacy Dipendenti (Art. 13 GDPR)** consegnata all'assunzione. Le informazioni legittimamente raccolte nell'ambito della tutela della sicurezza e del patrimonio aziendale possono essere utilizzate anche ai fini disciplinari, nei limiti previsti dalla normativa vigente e dal CCNL applicato.

---

## 4. Formazione, Restituzione Asset e Responsabilità (`A.5.11`, `A.6.3`, `A.6.4`)
* **Formazione:** La partecipazione alle sessioni annuali di consapevolezza sulla sicurezza informatica e sull'alfabetizzazione IA (*AI Literacy*, Art. 4 Reg. UE 2024/1689) è obbligatoria per tutto il personale (`PR.AT-01`).
* **Cessazione del rapporto:** Al termine del rapporto di lavoro o collaborazione, tutti i dispositivi, badge e documenti aziendali devono essere restituiti integri; gli account vengono disabilitati il giorno stesso.
* **Violazioni:** Il mancato rispetto intenzionale o gravemente negligente del presente regolamento può comportare provvedimenti disciplinari ai sensi del CCNL applicabile.

---

## 5. Presa Visione e Accettazione (Copia per Ufficio HR)

Il/La sottoscritto/a **________________________________________________** dichiara di aver ricevuto, letto e compreso il presente *Regolamento di Uso Accettabile (`POL-00 v1.0.0`)* e si impegna a rispettarne le disposizioni nello svolgimento della propria attività lavorativa.

* **Data:** `____ / ____ / 202__`
* **Firma del Dipendente / Collaboratore:** `________________________________________`

---

## 6. Riesame e Approvazione (`GV.PO-01`, `GV.PO-02`)

| Versione | Data | Autore | Approvato da (Organo di Amministrazione) | Sintesi Modifiche |
| :--- | :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-12-31` | `[Nome / Ruolo]` | `[Delibera / Firma Direzione]` | Prima emissione (rinumerata da `POL-07` a `POL-00` con integrazione clausola uso responsabile IA) |
