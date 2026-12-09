# Lab Technician app: `scrSamples` (sample list)

| Control | Type (classic) | Property | Formula |
|---|---|---|---|
| `lblTitle` | Label | Text | `"Samples"` |
| `txtSearch` | Text input | Default | `""` |
| `txtSearch` | Text input | HintText | `"Search Sample ID…"` |
| `ddStatus` | Drop down | Items | `Choices(Samples.'Sample Status')` |
| `ddStatus` | Drop down | AllowEmptySelection | `true` |
| `ddStatus` | Drop down | Default | `Blank()` |
| `galSamples` | Vertical gallery | Items | see below |

```powerfx
// galSamples.Items: delegable to Dataverse (Filter, =, Search, Sort)
// Search matches the typed text anywhere in Sample ID or Source Client.
Sort(
    Search(
        Filter(
            Samples,
            IsBlank(ddStatus.Selected.Value) || 'Sample Status' = ddStatus.Selected.Value
        ),
        txtSearch.Text,
        'Sample ID',
        'Source Client'
    ),
    'Created On',
    SortOrder.Descending
)
```
- First version used `StartsWith('Sample ID', txtSearch.Text)`, which needed the full "S-" prefix typed; replaced with `Search` for contains-matching across two columns.

## Notes
- `SortByColumns(..., "createdon", ...)` with a string column name is rejected in current Power Fx; `Sort` with the column identifier works and is still delegable.
- `IsBlank(ddStatus.Selected.Value) || ...` lets an empty drop down mean "all statuses" without breaking delegation (the left side does not reference a column).
