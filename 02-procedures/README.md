# 02-procedures | Procedure Operative Standard (SOP)

Questa cartella contiene le **5 procedure operative** che traducono le policy in `../01-policies/` in flussi ripetibili, assegnando ruoli, SLA e **registri di esecuzione (Audit Trail)** verificabili in fase di audit **ISO/IEC 27001:2022 (`A.5.37`)** e ispezione **ACN / NIS2**.

## Elenco delle Procedure

| ID          | File                                                                                               | Trigger / Frequenza                                      | Policy Collegata   | Misure ACN Allegato 1 / ISO 27001                                 |
| :---------- | :------------------------------------------------------------------------------------------------- | :------------------------------------------------------- | :----------------- | :---------------------------------------------------------------- |
| **PROC-01** | [`proc-01-csirt-incident-workflow.md`](proc-01-csirt-incident-workflow.md)                         | Su alert critico / segnalazione (`24h / 72h / 1 mese`)   | `POL-04`           | `RS.MA-01`, `RS.CO-02`, `DE.CM-01` (`A.5.24–A.5.28`)              |
| **PROC-02** | [`proc-02-backup-restore-testing.md`](proc-02-backup-restore-testing.md)                           | Automatica settimanale + **Test manuale trimestrale**    | `POL-03`           | `PR.DS-11`, `RC.RP-01`, `ID.IM-04` (`A.8.13`, `A.5.30`)           |
| **PROC-03** | [`proc-03-supplier-security-onboarding.md`](proc-03-supplier-security-onboarding.md)               | Pre-contrattuale + **Riesame annuale** (entro aprile)    | `POL-06`           | `GV.SC-01/02/04/05/07`, `ID.AM-04` (`A.5.19–A.5.23`)              |
| **PROC-04** | [`proc-04-user-lifecycle-and-access-review.md`](proc-04-user-lifecycle-and-access-review.md)       | Onboarding/Offboarding + **Access Review trimestrale**   | `POL-02`, `POL-07` | `GV.RR-04`, `PR.AA-01/03/05` (`A.5.11`, `A.5.16–A.5.18`, `A.8.2`) |
| **PROC-05** | [`proc-05-vulnerability-and-change-management.md`](proc-05-vulnerability-and-change-management.md) | **Mensile** (OpenVAS/Patching) + Bollettini CSIRT Italia | `POL-05`           | `ID.RA-01`, `ID.RA-08`, `PR.PS-02` (`A.8.8`, `A.8.32`, `A.8.34`)  |

## Come usarle
Ogni procedura include una sezione finale **Registro Evidenze di Esecuzione (Audit Trail)**: compila la tabella (o allega l'export/ticket corrispondente) ad ogni esecuzione per dimostrare l'effettiva applicazione dei controlli.
