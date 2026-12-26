---
id: NIS2-OVL-03
title: Mappatura Incidenti Significativi di Base (ACN Allegato 3)
version: "1.0.0"
status: draft
owner: CSIRT Referent
review_cycle: annual
last_updated: 2026-12-24
iso_27001_2022:
  - A.5.24
  - A.5.25
  - A.5.26
  - A.8.15
  - A.8.16
nis2_relevant: true
nis2_ref:
  - "D.Lgs. 138/2024 Art. 25"
  - "Determinazione ACN 379907/2025 - Allegato 3 (Soggetti Importanti)"
related_docs:
  - "../01-policies/pol-04-incident-management-csirt.md"
  - "../02-procedures/proc-01-csirt-incident-workflow.md"
  - "form-csirt-notification-draft.md"
technical_bridge:
  - "../04-technical-bridge/monitoring-wazuh-zabbix.md"
  - "../04-technical-bridge/network-segmentation-firewall.md"
---

# Mappatura Incidenti Significativi di Base (ACN Allegato 3)

Questo documento traduce le **3 fattispecie di incidente significativo di base** previste dall'**Allegato 3 della Determinazione ACN 379907/2025** (applicabile ai **Soggetti Importanti**) in segnali tecnici concreti rilevabili dallo stack di monitoraggio open source (**Wazuh**, **Zabbix**, **pfSense/OPNsense**).

L'obiettivo è eliminare l'incertezza durante il triage: sapere esattamente **quali alert tecnici fanno scattare il timer delle 24 ore** verso **CSIRT Italia** (Art. 25, D.Lgs. 138/2024).

> **Nota di perimetro:** La fattispecie **IS-4** (prevista dall'Allegato 4) si applica esclusivamente ai **Soggetti Essenziali** ed è pertanto esclusa da questo documento.

---

## 1. Matrice di Correlazione: Allegato 3 ↔ Alert Tecnici

| Codice ACN | Fattispecie (Soggetti Importanti)                                                                                                                                                    | Segnali su Wazuh (SIEM / FIM)                                                                                                                                                                                                                  | Segnali su Zabbix (Infra / SLA)                                                                                                                                                                        | Segnali su Firewall (pfSense / OPNsense)                                                                                                                       | Azione Immediata SysAdmin                                                                                                                                   |
| :--------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **IS-1**   | **Perdita di riservatezza**,  **verso l'esterno**, <br>Accesso non autorizzato, esfiltrazione o divulgazione di dati digitali di proprietà o sotto il controllo dell'organizzazione. | • Accessi anomali a share SMB/database fuori orario.<br>• Dump massivi di file o archivi (`.zip`/`.7z`) rilevati da FIM/Sysmon.<br>• Eventi di accesso a cartelle sensibili da account non autorizzati.                                        | • Picchi anomali e prolungati di traffico **Outbound** su interfacce WAN/server critici.<br>• Saturazione banda in uscita verso IP esteri non noti.                                                    | • Connessioni in uscita verso IP/domini in blacklist o paesi bloccati (GeoIP).<br>• Trasferimenti voluminosi su porte non standard o tunnel DNS/HTTPS anomali. | Isolare l'host sorgente, bloccare l'IP di destinazione sul firewall, preservare i log di rete e avviare la valutazione data breach (anche GDPR).            |
| **IS-2**   | **Perdita di integrità**,  **con impatto verso l'esterno**, <br>Alterazione, modifica o cancellazione non autorizzata di dati digitali o configurazioni di sistemi critici.          | • Alert **FIM (File Integrity Monitoring)** su file di sistema, configurazioni, webroot o database.<br>• Rilevamento di cifratura massiva file (comportamento ransomware).<br>• Modifiche non pianificate a GPO, registro Windows o utenti AD. | • Variazione improvvisa di checksum/hash su file monitorati.<br>• Errori applicativi o corruzione database rilevati dai check di integrità.                                                            | • Modifica non autorizzata di regole firewall, NAT o configurazioni VPN (log di sistema/audit).                                                                | Congelare le modifiche, scollegare l'host dalla rete (mantenendo accesa la VM per RAM/log), verificare l'integrità dei backup immutabili su PBS.            |
| **IS-3**   | **Perdita di disponibilità**<br>Indisponibilità o degrado critico di servizi/sistemi informativi e di rete oltre le soglie/SLA definiti dall'organizzazione.                         | • Arresto improvviso di servizi critici o demoni di sicurezza.<br>• Flood di errori di autenticazione o crash di servizio (DoS/DDoS applicativo).                                                                                              | • Trigger **High/Disaster** su host/servizi critici (`ICMP ping down`, `HTTP/SQL service down`, `Storage full`).<br>• Superamento delle soglie di downtime concordate per i servizi in perimetro NIS2. | • Saturazione tabella stati (state table) o picchi SYN flood su interfaccia WAN.<br>• Caduta persistente dei tunnel VPN o dei link primari/secondari.          | Verificare se la causa è un guasto hardware/rete o un attacco malevolo (DDoS/ransomware). Attivare il piano di continuità/DR se il ripristino supera l'RTO. |

---

## 2. Tempistiche Obbligatorie CSIRT Italia (Art. 25, D.Lgs. 138/2024)

Il conteggio dei termini inizia dal momento in cui l'organizzazione **viene a conoscenza dell'incidente significativo** (**T0**), ovvero quando il triage tecnico conferma ragionevolmente che l'evento non è un falso positivo e rientra in almeno una delle fattispecie `IS-1`, `IS-2` o `IS-3`.

```mermaid
flowchart LR
    A[Alert Tecnico<br/>Wazuh / Zabbix / FW] --> B{Triage SysAdmin +<br/>Referente CSIRT}
    B -->|Falso Positivo /<br/>Non Significativo| C[Chiusura e Log<br/>nel Registro Interno]
    B -->|Confermato IS-1..IS-3<br/>T0 = Consapevolezza| D[Entro 24 ore<br/>PREALLARME<br/>CSIRT Italia]
    D --> E[Entro 72 ore<br/>NOTIFICA INCIDENTE<br/>Valutazione & IOC]
    E --> F[Entro 1 mese<br/>RELAZIONE FINALE<br/>Root Cause & Mitigazioni]
```

| Fase | Scadenza da T0 | Contenuto Minimo Richiesto | Modulo nel Toolkit |
| :--- | :--- | :--- | :--- |
| **1. Preallarme** | **Entro 24 ore** | Indicazione se si sospetta un atto illecito o malevolo e se l'incidente può avere un impatto transfrontaliero. | `form-csirt-notification-draft.md` (Sez. 1) |
| **2. Notifica di incidente** | **Entro 72 ore** | Aggiornamento del preallarme, valutazione iniziale di gravità e impatto, indicatori di compromissione (**IOC**) disponibili. | `form-csirt-notification-draft.md` (Sez. 2) |
| **3. Relazione finale** | **Entro 1 mese** *(dalla notifica)* | Descrizione dettagliata (gravità/impatto), tipo di minaccia/causa radice (root cause), misure di mitigazione applicate e in corso. *(Se l'incidente è ancora in corso: relazione sui progressi + relazione finale entro 1 mese dalla chiusura).* | `form-csirt-notification-draft.md` (Sez. 3) |

---

## 3. Checklist Rapida di Triage per il Referente CSIRT

Prima di avviare la notifica sul portale CSIRT Italia, verificare rapidamente questi 4 punti:

- [ ] **Perimetro:** L'asset o il servizio coinvolto rientra nel perimetro NIS2 (`reg-01-critical-assets.csv`)?
- [ ] **Fattispecie:** L'evento corrisponde a uno o più codici dell'Allegato 3 (`IS-1`, `IS-2`, `IS-3`)?
- [ ] **Evidenze:** I log originali (Wazuh, firewall, Windows Event Log / syslog) sono stati esportati o messi al sicuro da sovrascrittura?
- [ ] **Coordinamento:** In caso di coinvolgimento di dati personali (`IS-1` / `IS-2`), è stato allertato il DPO/Management per la parallela valutazione **GDPR (72 ore al Garante)**?

---

> **Nota operativa:** In caso di dubbio sulla significatività di un incidente critico, è sempre preferibile inviare il **Preallarme entro 24 ore** (aggiornabile o rettificabile successivamente) piuttosto che rischiare una notifica tardiva.
