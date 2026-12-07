# Build Guide

We build this in phases. Each phase ends with something that works, plus a Git commit.

| Phase | What we build | Where |
|---|---|---|
| 0 | Accounts, environments, tools, GitHub repo | Browser + PC |
| 1 | Solution + publisher, then the 4 Dataverse tables | make.powerapps.com |
| 2 | Business rules + business process flow | make.powerapps.com |
| 3 | Model-driven app + sample data | make.powerapps.com |
| 4 | **First export to Git** (pac CLI) | PC |
| 5 | Canvas app for technicians (Power Fx, delegation) | make.powerapps.com |
| 6 | Power Automate flows (notifications, status, turnaround) | make.powerautomate.com |
| 7 | Power BI dashboard, embedded in the app | Power BI Desktop + service |
| 8 | Move the solution Dev → Test (managed) | PC + browser |

**Golden rule:** everything you create must be created *inside the solution* (Phase 1), never from the "Tables" or "Apps" pages directly. That is what lets us export it to Git and move it to Test.

---

## Phase 0: Setup

### 0.1 Get a Power Platform account (free)
1. Go to **https://aka.ms/PowerAppsDevPlan** and click **Get started free**.
2. Sign in with a **work or school** Microsoft account. Personal accounts (gmail, outlook.com, hotmail) are **not** accepted.
   - No work/school account? See "Account options" below.
3. When it finishes you land in **make.powerapps.com** with a Developer environment (it includes Dataverse).

### 0.2 Create two environments: Dev and Test
1. Go to **https://admin.powerplatform.microsoft.com** → **Manage** → **Environments** → **+ New**.
2. Name `Lab Dev`, Type **Developer**, keep the defaults → **Save**.
3. Repeat for `Lab Test`.
4. Back in make.powerapps.com, top right, the **Environment** picker lets you switch between them. Build everything in **Lab Dev**.

### 0.3 Tools on your PC
- Git ✅, VS Code ✅, Power Platform Tools extension (includes `pac`) ✅
- GitHub account: https://github.com/signup

### 0.4 GitHub repo
Created locally in `C:\Users\simon\lab-sample-tracker`, then pushed to a new GitHub repo.

### Account options (if you have no work/school account)
- A school or employer account usually works.
- A Microsoft 365 Business Basic trial creates a new work account (`you@yourname.onmicrosoft.com`), which you can then use for the Developer Plan.

---

Phases 1–8 are written out as we reach them.
