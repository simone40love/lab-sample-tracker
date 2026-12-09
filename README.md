# Laboratory Sample Tracking App — Microsoft Power Platform

> **Status: In progress.** A personal project for building hands-on Power Platform skills, modeled on a laboratory information management system (LIMS) workflow.

## What it does

A sample arrives at the lab, gets logged, goes through one or more tests, results are recorded and checked against limits, and a reviewer approves or rejects it. The app tracks every step and measures turnaround time.

```
 Intake  ──►  Testing  ──►  Review  ──►  Approval
(log sample)  (run tests,    (check       (approve /
              enter results)  results)     reject)
```

## Components

| # | Component | Technology | Status |
|---|-----------|------------|--------|
| 1 | Data model: Samples, Tests, Results, Test Methods | Dataverse | ✅ |
| 2 | Business rules (pass/fail, required fields) | Dataverse business rules | ✅ (see [known issues](docs/known-issues.md)) |
| 3 | Business process flow: Intake → Approval | Dataverse BPF | ✅ |
| 4 | Lab manager back-office app | Model-driven app | ✅ |
| 5 | Technician app for logging samples and results | Canvas app (Power Fx, delegable queries) | ⬜ |
| 6 | Notifications and automatic status changes | Power Automate cloud flows | ⬜ |
| 7 | Sample volume and turnaround dashboard, embedded in the app | Power BI | ⬜ |
| 8 | Packaged as a solution, source in Git, moved Dev → Test | Solutions, Power Platform CLI | ⬜ |

## Repository layout

```
docs/        Step-by-step build guide and design notes
solutions/   Unpacked solution source exported from the Dev environment (pac CLI)
scripts/     export-solution.ps1: export from Dev and unpack into solutions/
powerfx/     Power Fx formulas used in the canvas app, kept for readability and review
flows/       Notes on each Power Automate flow
powerbi/     Power BI report (.pbix / .pbip) and measure definitions
```

## Docs

- [Build guide](docs/GUIDE.md): the step-by-step plan, phase by phase
- [Data model](docs/data-model.md): tables, columns, relationships, rules
