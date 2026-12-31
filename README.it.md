# ISO/IEC 27001:2022 & NIS2 Italia Open Toolkit (`v1.2.0`)

[![Versione](https://img.shields.io/badge/versione-1.2.0-blue.svg)]()
[![Standard](https://img.shields.io/badge/ISO%2FIEC-27001%3A2022%2FAmd%201%3A2024-green.svg)]()
[![NIS2](https://img.shields.io/badge/NIS2%20Italia-D.Lgs.%20138%2F2024%20%7C%20ACN%20379907%2F2025-orange.svg)]()
[![Companion](https://img.shields.io/badge/companion-sysadmin--hardening--playbooks-purple.svg)](https://github.com/christiancleva/sysadmin-hardening-playbooks)

> 🇬🇧 **English version available here:** [`README.md`](README.md)

Un toolkit documentale e tecnico **open-source, snello e pronto per l'audit**, progettato per le **PMI italiane** che devono allinearsi contemporaneamente alla norma **ISO/IEC 27001:2022** e alla **Direttiva NIS2** (**D.Lgs. 138/2024**, **Determinazione ACN 379907/2025** e **Determinazione ACN 314287/2026**) in qualità di **Soggetti Importanti**.

### Principi di Progettazione
* **Architettura Policy "7+1":** 1 Regolamento Dipendenti (`POL-00`) pronto da consegnare e far firmare in fase di onboarding HR, più 7 policy core (`POL-01`–`POL-07`) che coprono il 100% dell'Annex A ISO 27001, dell'Allegato 1 ACN e la **Governance dell'Intelligenza Artificiale** (EU AI Act / L. 132/2025) senza creare debito di riesame annuale in CdA ex Art. 23.
* **Overlay NIS2 Modulare:** Il core ISO/IEC 27001:2022 resta pulito e riutilizzabile; il "delta" normativo italiano (37 misure di base, calendario portale ACN, notifiche `IS-1`/`IS-2`/`IS-3`) è isolato in `05-nis2-italy-overlay/`.
* **Ponte Tecnico & Compliance-as-Code (`v1.2.0`):** Ogni requisito di compliance è collegato a guide implementative reali su stack open-source o gratuiti (**Wazuh**, **Zabbix**, **pfSense/OPNsense**, **Proxmox VE/PBS**, **Veeam CE + M365**, **Greenbone/OpenVAS**) e a snippet eseguibili pronti all'uso in [`04-technical-bridge/snippets/`](04-technical-bridge/snippets/README.md) (regole XML Wazuh, template Zabbix Linux/Windows, playbook Ansible e script read-only AD/PBS). Per i runbook operativi di hardening passo-passo rivolti agli Amministratori di Sistema, vedi il repository companion **[`sysadmin-hardening-playbooks`](https://github.com/christiancleva/sysadmin-hardening-playbooks)** (37 playbook su 8 domini infrastrutturali).
* **Pronto per Git e Obsidian:** Frontmatter YAML standardizzato in inglese su tutti i file Markdown e registri CSV visualizzabili direttamente su GitHub.

---

## Architettura del Repository

Ogni cartella è modulare e contiene il proprio `README.md` di indice: in questo modo puoi aggiungere nuove guide, policy o procedure senza dover aggiornare ogni volta la documentazione principale.

```mermaid
flowchart TB
    CORE["00-isms-core/<br/>Perimetro, RACI & SoA"] --> POL["01-policies/<br/>Suite Policy '7+1'"]
    POL --> PROC["02-procedures/<br/>Procedure SOP & Audit Trail"]
    PROC --> REG["03-registers/<br/>Registri Vivi (CSV)"]
    POL -.-> TECH["04-technical-bridge/<br/>Guide Tecniche SysAdmin (EN)"]
    CORE -.-> NIS2["05-nis2-italy-overlay/<br/>Delta Normativo ACN / NIS2 (IT)"]
```

| Cartella | Ruolo | Lingua | Contenuto e Indice |
| :--- | :--- | :---: | :--- |
| **[`00-isms-core/`](00-isms-core/)** | Governance Core | IT / EN | Perimetro SGSI (`Amd 1:2024`), Matrice RACI, Metodologia Rischi, Obiettivi/KPI (`6.2`/`9.1`) e `SoA` 93 controlli. |
| **[`01-policies/`](01-policies/)** | Suite Policy | IT | Architettura snella "7+1" (`POL-00` Regolamento Dipendenti con Art. 4 Statuto Lavoratori + 7 policy core IT/Governance/IA). |
| **[`02-procedures/`](02-procedures/)** | Procedure SOP | IT | 5 flussi operativi passo-passo con tabelle *Audit Trail* per le verifiche periodiche. |
| **[`03-registers/`](03-registers/)** | Registri Vivi | EN / IT | 7 template CSV (Asset Critici, Rischi, Fornitori ICT, Incidenti, NC/CAPA, Formazione, Parco Endpoint). |
| **[`04-technical-bridge/`](04-technical-bridge/)** | Ponte Tecnico | EN | 6 guide sysadmin open-source + [`snippets/`](04-technical-bridge/snippets/README.md) eseguibili sotto licenza MIT (`v1.1.0`). |
| **[`05-nis2-italy-overlay/`](05-nis2-italy-overlay/)** | Delta NIS2 Italia | IT | Specifiche italiane: checklist 37 misure ACN, calendario portale, `IS-1..IS-3` e moduli CSIRT. |
| **[`99-templates/`](99-templates/)** | Template | IT / EN | 5 modelli standardizzati: Policy, Procedura, Audit Interno (`9.2`), Riesame Direzione (`9.3`), Questionario Fornitori. |

---

## Matrice di Copertura (ISO/IEC 27001:2022 + NIS2 / ACN)

| Dominio | ISO/IEC 27001:2022 | ACN Det. 379907/2025 (Allegati 1 e 3) | Policy e Procedure | Ponte Tecnico e Registri |
| :--- | :--- | :--- | :--- | :--- |
| **Governance e Rischi** | `Cl. 4–6`, `A.5.1–A.5.4`, `A.5.31`, `A.6.3` | `GV.OC-04`, `GV.RM-03`, `GV.RR-02/04`, `GV.PO-01/02`, `ID.RA-05/06`, `ID.IM-01`, `PR.AT-01` | `POL-00`, `POL-01` | `00-isms-core/`, `reg-02`, `acn-obligations-calendar.md` |
| **Controllo Accessi e IAM** | `A.5.11`, `A.5.15–A.5.18`, `A.6.7`, `A.8.2–A.8.5` | `PR.AA-01`, `PR.AA-03`, `PR.AA-05`, `PR.AA-06`, `PR.DS-01` | `POL-00`, `POL-02`, `PROC-04` | `hardening-linux-and-ad.md`, `network-segmentation-firewall.md` |
| **Backup e Continuità** | `A.5.29`, `A.5.30`, `A.8.6`, `A.8.13`, `A.8.14` | `PR.DS-11`, `ID.IM-04`, `RC.RP-01` | `POL-03`, `PROC-02` | `immutable-backup-proxmox-pbs.md`, `immutable-backup-veeam-m365.md`, `reg-01` |
| **Rilevamento e Incidenti** | `A.5.5`, `A.5.24–A.5.28`, `A.6.8`, `A.8.15–A.8.17` | `DE.CM-01`, `PR.PS-04`, `RS.MA-01`, `RS.CO-02`, `IS-1`, `IS-2`, `IS-3` | `POL-04`, `PROC-01` | `monitoring-wazuh-zabbix.md`, `acn-significant-incidents-all3.md`, `form-csirt-notification-draft.md` |
| **Vulnerabilità e Rete** | `A.5.6–A.5.7`, `A.8.7–A.8.9`, `A.8.20–A.8.25`, `A.8.31–A.8.34` | `ID.RA-01`, `ID.RA-08`, `PR.PS-02`, `PR.PS-06`, `PR.IR-01`, `PR.DS-02`, `DE.CM-09` | `POL-05`, `PROC-05` | `vulnerability-management-openvas.md`, `network-segmentation-firewall.md`, `hardening-linux-and-ad.md` |
| **Supply Chain e Cloud** | `A.5.19–A.5.23`, `A.6.6`, `A.7.6`, `A.8.30` | `GV.SC-01/02/04/05/07`, `ID.AM-04` | `POL-06`, `PROC-03` | `reg-03-suppliers-inventory.csv`, `immutable-backup-veeam-m365.md` |
| **Governance e Uso Sicuro IA** | `A.5.10`, `A.5.12`, `A.5.23`, `A.5.31–A.5.32`, `A.5.34`, `A.6.3`, `A.8.12` | `GV.PO-01`, `GV.SC-01`, `ID.AM-04`, `PR.AT-01`, `PR.DS-01` *(+ EU AI Act / L. 132/2025)* | `POL-07`, `POL-00`, `PROC-03` | `reg-03-suppliers-inventory.csv`, `reg-06-training-awareness.csv`, `network-segmentation-firewall.md` |

---

## Guida Rapida di Adozione (`v1.2.0`)

1. **Clona in un Repository Privato:** Non caricare mai IP pubblici reali, nominativi o registri dei rischi aziendali in un repository pubblico.
2. **Definisci Perimetro, Rischi e KPI:** Personalizza `00-isms-core/isms-scope.md` (inclusa valutazione `Amd 1:2024`), `raci-governance-matrix.md`, `risk-assessment-methodology.md` e `isms-objectives-and-kpis.md`.
3. **Popola i Registri Operativi:** Sostituisci le righe di esempio sanitizzate in `03-registers/` (`reg-01` – `reg-07`) con gli asset, i rischi, i fornitori ICT/cloud, gli incidenti, le CAPA, la formazione e il parco endpoint reali.
4. **Esegui la Gap Analysis NIS2:** Compila `05-nis2-italy-overlay/nis2-gap-analysis-checklist.md` (37 misure), risolvi i 6 controlli `TBD` e aggiorna la colonna `status` in `00-isms-core/soa-iso27001-nis2.csv`.
5. **Approva le Policy (Art. 23):** Personalizza i segnaposto (`[Nome Azienda]`) in `01-policies/`, ottieni la delibera/approvazione dell'Organo di Amministrazione (`status: approved`) e raccogli le firme dei dipendenti su `pol-00-acceptable-use-employees.md`.
6. **Implementa, Usa gli Snippet e Raccogli Evidenze:** Applica le guide e gli snippet eseguibili in `04-technical-bridge/` (`snippets/`), compila gli *Audit Trail* in `02-procedures/` e produci Audit Interno (`9.2`) e Riesame della Direzione (`9.3`) tramite `99-templates/`.

> **Disclaimer:** Questo toolkit è un acceleratore operativo open-source e non costituisce consulenza legale formale. Valida sempre gli adempimenti normativi finali con il tuo DPO, ufficio legale o auditor accreditato ISO/IEC 27001.
