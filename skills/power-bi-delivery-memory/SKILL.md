---
name: power-bi-delivery-memory
description: Reusable Power BI delivery workflow and bug memory for PBIP/PBIR/TMDL projects sourced from Excel. Use when building, debugging, validating, refreshing, packaging, or handing off a Power BI dashboard, especially when a previous run left a blank page, invalid visual, stale model, path failure, or pbi-cli/Desktop mismatch.
---

# Power BI Delivery Memory

This skill is the runbook and durable memory for the Power BI assistant in AionUI. It exists to make each run faster and to prevent previously observed framework errors from returning.

## Before Work

1. Read `references/lessons.md` before changing files.
2. Inspect the workspace and identify the PBIP entry, `.Report` PBIR folder, `.Dataset` semantic model, and Excel source.
3. Back up the project before overwriting generated artifacts. Ask before destructive changes to user-owned files.
4. Follow the delivery scope explicitly requested by the user. For a local-only project, keep the known local Excel path and do not block completion on customer environment details. Only design a portable customer path when cross-machine delivery is explicitly requested.

## Layer Discipline

- Change tables, columns, measures, relationships, partitions, and M code in TMDL or the official modeling MCP. Do not create delivery tables through a live engine connection.
- Change pages, visuals, bindings, filters, themes, and layout in PBIR with the pbi-cli report skills.
- Use `pbi connect` and `pbi dax execute` only for live inspection and verification after Desktop is open.
- Keep the report and model formats separate. A Desktop-compatible project may require `model.bim`; do not assume a mixed TMDL/model.bim folder is portable without opening it.

## Known Compatibility Checks

### pbi-cli visual binding

In the tested `pbi-cli-tool` 3.11.1 distribution (`pbi --version` incorrectly reports 3.10.10 because the package has a stale internal version constant), `visual bind --field` for slicers and `--value` for table columns can emit a `Measure` expression even when the source is a normal column. Desktop then shows an error visual or silently removes it. After binding:

1. Inspect `visual.json`.
2. Require ordinary fields to use `Column` and measures to use `Measure`.
3. For a failed slicer/table, patch the affected projection to `Column`, validate, close Desktop, and reopen before judging the fix.

Chart category/legend/row bindings normally emit `Column`; chart values and card fields normally emit `Measure`. Treat this as a check, not an assumption.

### Slicer default

Create slicers in dropdown mode unless the user explicitly requests a visible list or tile slicer. In PBIR, set `visual.objects.data[0].properties.mode.expr.Literal.Value` to `'Dropdown'`. Validate the report and reopen Desktop to verify the rendered control, because pbi-cli does not currently expose a dedicated dropdown option.

### Refresh and DAX

- A freshly opened PBIP can show blank cards until Desktop refreshes the model. Blank-on-open is not proof that the PBIR is broken.
- Validate PBIR with `pbi report validate --full`, then open Desktop and visually inspect every page after refresh. Never trust CLI exit code alone.
- Use an integer-cast verification query such as `INT([Sales Amount])` when pbi-cli cannot serialize .NET `Decimal` results. Compare row counts, orders, sales, profit, returns, and targets.

## Build and Test Loop

1. Scaffold a minimal report with one page and one card.
2. Open it in Desktop, refresh, and confirm the card has data.
3. Add pages and visuals in small batches; validate after each batch.
4. Reopen Desktop after PBIR edits; use screenshots or UI inspection to catch invalid visuals.
5. Modify one Excel value in a backed-up test copy, refresh, and confirm the expected measure delta. Restore the original value and refresh again.
6. For local-only work, test opening, refreshing, and Excel changes on the current machine. Test a different path or machine only when the user explicitly requests portable or customer-machine delivery.

## Recording New Lessons

Record only reproducible facts: trigger, symptom, cause, fix, and verification. Add a dated entry to `references/lessons.md` after each run that exposes a new failure or workaround. Use `scripts/record_lesson.ps1` when convenient; keep entries short and searchable. Do not record secrets, customer data, or speculative explanations.

## Delivery Gate

Before saying “完成”, confirm:

- `.pbip` opens into the intended first page;
- all pages and visuals display without error icons;
- refresh updates data from Excel;
- DAX totals match the expected test values;
- the project contains the report and semantic model it references;
- the local Excel path works for local-only delivery;
- a portable Excel path and different-machine test are required only when the user explicitly requests cross-machine delivery.
