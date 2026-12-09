# Known Issues

## "STAT needs a due date" business rule does not fire on the form

- **Rule:** Sample → *STAT needs a due date* (IF Priority = STAT THEN Due Date is Business Required, ELSE Not Business Required). Scope: Entity. Status: On.
- **Symptom:** setting Priority to STAT on the Sample main form does not show the required ✱ on Due Date.
- **What works:** the other two rules (*Rejected needs a reason* on Sample, *Set Outcome Pass or Fail* on Result) fire correctly in the same app, so client-side business rules are reaching the form.
- **Checked:** the exported rule definition is correct (condition `lab_priority = 851170002` = STAT, actions on `lab_duedate`). Deactivating and re-activating the rule did not help.
- **Likely cause:** the rule was first saved with the wrong condition field, then edited; the generated form logic appears stale.
- **Next step to try:** delete the rule and rebuild it from scratch (Phase 2 steps in the build guide).
