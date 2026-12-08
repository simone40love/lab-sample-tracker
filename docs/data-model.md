# Data Model (Dataverse)

All custom tables and columns use the publisher prefix **`lab_`** (set up in Phase 1).

## Relationships

```
Test Method (1) ──< (many) Test
Sample      (1) ──< (many) Test (1) ──< (many) Result
```

One sample can have many tests (e.g. pH and lead on the same water sample). One test can have many result lines.

## Tables

### Sample (`lab_sample`)
| Display name | Type | Notes |
|---|---|---|
| Sample ID | Autonumber (primary name) | Format `S-{SEQNUM:6}` → S-000001 |
| Sample Type | Choice | Water, Soil, Blood, Tissue, Other |
| Source / Client | Text | Who submitted it |
| Priority | Choice | Routine, Urgent, STAT |
| Sample Status (`lab_status`) | Choice | Received, In Testing, Awaiting Review, Approved, Rejected. Default Received. (Named "Sample Status" because every table already has a built-in read-only "Status" = Active/Inactive.) |
| Received On | Date and time | Defaults to now |
| Due Date | Date and time | Required when Priority = STAT (business rule) |
| Approved On | Date and time | Set by flow on approval |
| Turnaround (hours) | Decimal | Set by flow: Approved On − Received On |
| Rejection Reason | Multiline text | Required when Status = Rejected (business rule) |
| Notes | Multiline text | |

### Test Method (`lab_testmethod`), reference data
| Display name | Type | Notes |
|---|---|---|
| Method Name | Text (primary name) | e.g. "pH", "Lead (Pb)", "Glucose" |
| Method Code | Text | e.g. EPA-150.1 |
| Unit | Text | e.g. mg/L |
| Lower Limit | Decimal | |
| Upper Limit | Decimal | |
| Target Turnaround (hours) | Whole number | |

### Test (`lab_test`)
| Display name | Type | Notes |
|---|---|---|
| Test ID | Autonumber (primary name) | Format `T-{SEQNUM:6}` |
| Sample | Lookup → Sample | Required |
| Test Method (`lab_testmethodref`) | Lookup → Test Method | Required |
| Test Status | Choice | Pending, In Progress, Complete |
| Assigned To | Lookup → User | |
| Started On / Completed On | Date and time | |

### Result (`lab_result`)
| Display name | Type | Notes |
|---|---|---|
| Result Name | Text (primary name) | |
| Test | Lookup → Test | Required |
| Value | Decimal | |
| Unit | Text | Copied from the method |
| Lower Limit / Upper Limit | Decimal | Copied from the method |
| Outcome | Choice | Pass, Fail |
| Entered On | Date and time | |

## Business rules

| Table | Rule |
|---|---|
| Sample | If Priority = STAT → Due Date is required |
| Sample | If Status = Rejected → Rejection Reason is required |
| Result | If Value < Lower Limit **or** Value > Upper Limit → Outcome = Fail, else Pass |

## Business process flow: "Sample Lifecycle" (on Sample)

| Stage | Key fields (steps) |
|---|---|
| Intake | Sample Type, Source / Client, Priority, Received On |
| Testing | Status (In Testing) |
| Review | Status (Awaiting Review) |
| Approval | Status (Approved / Rejected), Rejection Reason |
