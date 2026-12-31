---
id: ISMS-CORE-01
title: Perimetro del Sistema di Gestione della Sicurezza delle Informazioni (SGSI)
version: "1.0.0"
status: draft
owner: Management / CISO
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - Clause 4.1
  - Clause 4.2
  - Clause 4.3
  - "ISO/IEC 27001:2022/Amd 1:2024 (Climate Action Changes)"
  - A.5.31
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 7, Art. 24, Art. 30"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.OC-04)"
related_docs:
  - "soa-iso27001-nis2.csv"
  - "raci-governance-matrix.md"
  - "../03-registers/reg-01-critical-assets.csv"
  - "../03-registers/reg-03-suppliers-inventory.csv"
---

# Perimetro del SGSI e Sistemi Rilevanti (ISMS Scope)

Questo documento definisce i confini organizzativi, fisici e tecnologici del Sistema di Gestione della Sicurezza delle Informazioni (**ISO/IEC 27001:2022 — Clausola 4.3**) e identifica il perimetro dei **sistemi informativi e di rete rilevanti** ai fini NIS2 (**`GV.OC-04`** — Determinazione ACN 379907/2025).

---

## 1. Profilo dell'Organizzazione

| Campo | Valore |
| :--- | :--- |
| **Ragione Sociale** | `[Nome Azienda S.r.l. / S.p.A.]` |
| **Sede Legale e Operativa** | `[Indirizzo completo]` |
| **Classificazione NIS2** | `Soggetto Importante (D.Lgs. 138/2024)` *(o Non Soggetto)* |
| **Settore / Sottosettore NIS2** | `[es. Allegato II — Settore Manifatturiero / Servizi Digitali]` |
| **Dichiarazione di Applicabilità (SoA)** | `soa-iso27001-nis2.csv` |

---

## 2. Dichiarazione del Perimetro (Scope Statement)

> *"Il Sistema di Gestione della Sicurezza delle Informazioni (SGSI) di `[Nome Azienda]` copre la progettazione, gestione, erogazione e supporto dei servizi `[descrivere servizi core aziendali]`, inclusi i relativi processi amministrativi, l'infrastruttura IT/rete on-premise e cloud, nonché le interfacce verso i fornitori ICT critici, secondo quanto dettagliato nella Dichiarazione di Applicabilità (`soa-iso27001-nis2.csv`)."*

---

## 3. Analisi del Contesto Interno ed Esterno (Clausola 4.1)

| Dimensione | Fattori Rilevanti (esempio PMI italiana — adattare al contesto reale) | Impatto sul SGSI / Perimetro NIS2 |
| :--- | :--- | :--- |
| **Interno — Organizzazione e Risorse** | Team IT snello con forte polivalenza operativa; necessità di mantenere segregazione dei compiti (`A.5.3`) e continuità in caso di assenza di figure chiave. | Automazione monitoraggio (Wazuh/Zabbix), documentazione procedure `PROC-01..05`, nomina Sostituto CSIRT. |
| **Interno — Infrastruttura e Asset** | Architettura ibrida (server on-premise virtualizzati Proxmox/AD + servizi cloud M365 + parco endpoint/laptop in trasferta). | Segmentazione VLAN, cifratura endpoint (`reg-07`), backup immutabili 3-2-1-1-0 (`PBS` + `Veeam CE`). |
| **Esterno — Normativo e Legale** | Obblighi **D.Lgs. 138/2024 (NIS2)** e **Determinazione ACN 379907/2025**, **GDPR (UE 2016/679)**, **EU AI Act (Reg. UE 2024/1689)** e **L. 132/2025**, **Art. 4 L. 300/1970** (Statuto Lavoratori), Provvedimento Garante *Amministratori di Sistema*. | Doppio perimetro `ISO+NIS2` / `Shared-NIS2` / `ISO-Only`, scadenzario ACN, trasparenza log in `POL-00` e governance IA in `POL-07`. |
| **Esterno — Minacce Cyber e Mercato** | Elevata esposizione a ransomware, phishing mirato e attacchi alla supply chain ICT; richieste crescenti di qualifica sicurezza da parte dei clienti. | MFA obbligatoria, patching basato su SLA (`PROC-05`), qualifica fornitori (`PROC-03`). |
| **Esterno — Fattori Climatici (`Amd 1:2024`)** | Ondate di calore estreme, eventi meteo intensi e instabilità della rete elettrica su locali tecnici/sala server. | Valutazione dedicata nella sezione successiva e mitigazioni fisiche/DR (`POL-03`). |

---

## 4. Valutazione Fattori Climatici (ISO/IEC 27001:2022/Amd 1:2024)

### 4.1 Pertinenza del Cambiamento Climatico nel Contesto (Clausola 4.1)
L'organizzazione determina che il cambiamento climatico è una **questione pertinente** per il proprio Sistema di Gestione della Sicurezza delle Informazioni, con particolare riferimento alla **disponibilità e resilienza fisica** delle infrastrutture ICT (sala server on-premise, continuità elettrica e connettività).

| Fattore Climatico Rilevante | Impatto Potenziale su Asset ICT / Perimetro NIS2 | Controlli e Mitigazioni nel Toolkit |
| :--- | :--- | :--- |
| **Ondate di calore estreme** | Surriscaldamento sala server, degrado o fermo hardware, sovraccarico impianti HVAC. | Monitoraggio temperatura/umidità e allarmi **Zabbix**, condizionamento ridondato (`A.7.5`, `A.7.11`). |
| **Eventi meteo estremi / Alluvioni** | Danni fisici ai locali tecnici, interruzione linee elettriche o fibra ottica (rischio `IS-3`). | UPS/gruppo elettrogeno, backup off-site/immutabili (`PROC-02`, `TECH-04/05`), failover WAN (`POL-03`). |
| **Instabilità rete elettrica** | Micro-interruzioni o blackout prolungati con corruzione dati o arresto servizi critici. | Protezione UPS monitorata via Zabbix, spegnimento controllato automatico, piano DR (`POL-03`). |

*(Eventuali scenari climatici con rischio residuo significativo sono censiti e trattati in `../03-registers/reg-02-risk-register.csv`.)*

### 4.2 Requisiti delle Parti Interessate (Clausola 4.2)
L'organizzazione ha valutato se le parti interessate pertinenti (clienti, enti regolatori ACN, compagnie assicurative, fornitori cloud/datacenter) esprimano requisiti legati al cambiamento climatico:
* **Stato attuale:** `[Nessun requisito contrattuale o normativo specifico ulteriore rispetto agli SLA di continuità operativa e resilienza fisica già coperti da POL-03 e dal D.Lgs. 138/2024 / oppure specificare eventuali clausole ESG/clienti]`.
* **Riesame:** La pertinenza di tali fattori e requisiti viene rivalutata annualmente in sede di **Riesame della Direzione** (`../99-templates/template-management-review.md`, Clausola 9.3).

---

## 5. Confini Operativi del Perimetro

### 5.1 Sedi Fisiche Incluse
* **`[Sede Principale]`:** Uffici direzionali, operativi e sala server / armadi rack principali.
* **`[Sedi Secondarie / Magazzini]`:** *(elencare o indicare "Nessuna")*.
* **Lavoro da remoto:** Postazioni aziendali gestite connesse tramite VPN cifrata con MFA.

### 5.2 Sistemi Informativi, Reti e Servizi Rilevanti (`GV.OC-04`)
L'elenco dettagliato dei singoli asset è mantenuto in `../03-registers/reg-01-critical-assets.csv`. A livello macro rientrano nel perimetro:
* **Infrastruttura Core & Virtualizzazione:** Cluster hypervisor (es. Proxmox VE), sistemi di backup immutabili (es. PBS), storage e Active Directory / Identity Provider.
* **Rete e Sicurezza Perimetrale:** Firewall (es. pfSense/OPNsense), switch gestiti, VLAN segmentate, tunnel VPN e servizi DNS/NTP.
* **Applicazioni e Servizi Critici:** ERP aziendale, database gestionali, file server, posta elettronica e servizi web esposti.
* **Monitoraggio e Difesa:** Stack SIEM/XDR (es. Wazuh), monitoraggio infrastrutturale (es. Zabbix) e vulnerability scanner (es. OpenVAS).

### 5.3 Servizi Esterni e Dipendenze Critiche
Rientrano nel perimetro di valutazione del rischio tutti i fornitori ICT che ospitano dati, gestiscono connettività o accedono ai sistemi rilevanti (censiti in `../03-registers/reg-03-suppliers-inventory.csv`).

---

## 6. Esclusioni Giustificate

Eventuali esclusioni dal perimetro devono essere motivate e non devono compromettere la sicurezza dei sistemi rilevanti:

| Elemento Escluso | Motivazione | Condizione di Isolamento |
| :--- | :--- | :--- |
| `[es. Rete Wi-Fi Ospiti]` | Non trasporta dati aziendali né eroga servizi critici. | Segregata su VLAN dedicata con client isolation e blocco totale verso le LAN interne. |
| `[es. Impianti OT / Macchinari isolati]` | Rete dedicata non connessa a Internet né alla rete corporate. | Nessun accesso remoto diretto; eventuale scambio limitato a servizi strettamente controllati (es. solo NTP). |

---

## 7. Parti Interessate e Requisiti Applicabili (Clausola 4.2)

| Parte Interessata | Requisiti Principali | Riferimento |
| :--- | :--- | :--- |
| **ACN / CSIRT Italia** | Misure di base Allegato 1, notifiche Art. 25 (Allegato 3), aggiornamenti portale ACN. | `../05-nis2-italy-overlay/` |
| **Garante Privacy (GDPR)** | Tutela dati personali e notifica data breach entro 72 ore. | Reg. (UE) 2016/679 |
| **Clienti e Partner** | Continuità operativa, riservatezza dati, SLA e requisiti di supply chain. | Contratti / NDA |
| **Organo di Amministrazione** | Approvazione misure, sorveglianza e conformità Art. 23 D.Lgs. 138/2024. | `raci-governance-matrix.md` |
