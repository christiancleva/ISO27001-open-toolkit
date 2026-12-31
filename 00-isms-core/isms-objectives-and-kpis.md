---
id: ISMS-CORE-04
title: Obiettivi di Sicurezza delle Informazioni e KPI (Clausole 6.2 e 9.1)
version: "1.0.0"
status: draft
owner: IT Manager / Management
review_cycle: annual
last_updated: 2026-12-26
iso_27001_2022:
  - Clause 6.2
  - Clause 9.1
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 23, Art. 24"
  - "Determinazione ACN 379907/2025 - Allegato 1 (GV.PO-01, ID.IM-01)"
related_docs:
  - "isms-scope.md"
  - "../03-registers/reg-02-risk-register.csv"
  - "../03-registers/reg-04-security-incidents.csv"
  - "../03-registers/reg-06-training-awareness.csv"
  - "../03-registers/reg-07-endpoint-fleet-inventory.csv"
  - "../99-templates/template-management-review.md"
---

# Obiettivi di Sicurezza delle Informazioni e KPI

## 1. Scopo
Questo documento formalizza gli **Obiettivi di Sicurezza delle Informazioni (Clausola 6.2)** e i relativi **Indicatori di Efficacia / KPI (Clausola 9.1)**, approvati annualmente dall'Organo di Amministrazione in sede di Riesame della Direzione (`template-management-review.md`).

---

## 2. Tabella Obiettivi Annuali e KPI Misurabili

| ID | Obiettivo di Sicurezza | KPI / Metrica | Target | Frequenza Misura | Fonte Evidenza | Owner | Scadenza |
| :--- | :--- | :--- | :---: | :---: | :--- | :--- | :---: |
| **OBJ-01** | Proteggere gli accessi remoti e privilegiati | `%` account admin, VPN e M365 protetti da **MFA** | `100%` | Trimestrale | `PROC-04` / Export AD & M365 | SysAdmin | Continuo |
| **OBJ-02** | Garantire la resilienza e il ripristino dei dati critici | Esito test di restore entro **RPO/RTO** target | `4/4` test `PASS` (`100%`) | Trimestrale | `PROC-02` / PBS & Veeam HLR | SysAdmin | Continuo |
| **OBJ-03** | Ridurre la finestra di esposizione alle vulnerabilità | `%` patch **P1 (Critiche)** / **P2 (Alte)** applicate entro SLA | `≥ 95%` | Mensile | `PROC-05` / Report OpenVAS | SysAdmin | Continuo |
| **OBJ-04** | Garantire la tempestività di triage e notifica NIS2 | Tempo medio di triage iniziale (`Rilevazione → T0 Consapevolezza`) e rispetto scadenze **CSIRT 24h/72h** da `T0` | Triage `< 2h` / Notifiche `100%` nei tempi | Ad ogni incidente | `PROC-01` / `reg-04` | CSIRT Referent | Continuo |
| **OBJ-05** | Assicurare consapevolezza del personale e del CdA | `%` dipendenti con awareness annuale (*incl. AI Literacy Art. 4*) e firma **`POL-00`** + formazione CdA Art. 23 | `100%` | Annuale | `reg-06-training-awareness.csv` | IT Manager / HR | Q4 |
| **OBJ-06** | Mantenere protetto e censito il parco endpoint | `%` endpoint in uso con **cifratura disco** e **agent EDR/Wazuh** attivi | `100%` | Trimestrale | GLPI / `reg-07` | SysAdmin | Continuo |

---

## 3. Gestione degli Scostamenti
Qualora un KPI risulti inferiore al target per due misurazioni consecutive (o al di sotto della soglia critica in un singolo ciclo, es. test di restore fallito), l'Owner apre una **Non Conformità / Azione Correttiva** in `../03-registers/reg-05-non-conformities-capa.csv` e ne riferisce al Riesame della Direzione.
