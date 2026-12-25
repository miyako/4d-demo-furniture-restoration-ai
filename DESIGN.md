# Design — Atelier No.7 Restoration Workbench

## Business and operator
A small furniture restoration studio takes client pieces (chairs, tables, boxes)
on intake, plans treatment stages (assessment, cleaning, joinery repair, veneer
re-lay, finishing), and must quote an estimate before starting. The workshop
lead is the operator: they quote, run the bench and must explain at the end why
the actual cost differs from the quote.

Daily pain: estimates live in one place, stage time in another, and the
before/after story of a piece is scattered across paper job sheets.

## Two interaction sketches

### Sketch A — "Job sheet list" (rejected)
A classic list-of-work-orders form with a tabbed detail pane (Estimate / Stages
/ Photos). Safe CRUD, but the planned-versus-actual story is hidden behind tabs
and the operator has to mentally subtract the estimate from the actual.

### Sketch B — "Workbench" (chosen)
A three-pane workbench with no tab hunting:

```
+-------------------+----------------------------------------+--------------------------+
| PIECES            |  Willow side table    (client · type)  |  ESTIMATE LEDGER         |
| (list box)        |  ------------------------------------  |  Original estimate       |
|  FR-2026-001      |  TREATMENT STRIP                         |   2.00 h × USD 50.00     |
|  FR-2026-002      |  [#][Stage][Material][Plan][Actual][St]  |   materials USD 30.00    |
|  FR-2026-003      |  chronological stage list box            |   = USD 130.00  (frozen) |
|                   |  [Record 1 h extra][Add][Edit]...        |  Actual to date          |
|  [+ New intake]   |  ------------------------------------  |   3.00 h × USD 50.00     |
|                   |  BEFORE | AFTER   material swatch         |   materials USD 30.00    |
|  [Tutorial]       |  condition text / outcome text           |   = USD 180.00           |
|                   |                                        |  [====bars====]  +USD 50  |
+-------------------+----------------------------------------+--------------------------+
```

Why it helps this operator: the quote, the plan, the hours and the story of the
piece are visible at once. Selecting a stage is the one gesture that drives
everything else. "Record 1 h extra" writes a real stage row to the
chronological strip, so the extra hour is history, not an edited number — and
the original estimate stays frozen beside the moving actual total.

## Distinctive working interactions
1. **Chronological treatment strip** — the stages list box is the work plan
   and the work history at once. New labour is recorded as an appended stage
   (`Additional labour`, planned 0 h, actual n h). The strip therefore never
   loses the order of events.
2. **Before / After workbench** — the same panel toggles between the intake
   condition note and the outcome note, with the piece's material palette
   swatch beside it.
3. **Frozen original estimate** — the estimate is a snapshot written when the
   plan is created (`estimateHours`, `estimateRate`, `estimateMaterials`,
   `estimateTotal`, `estimateSavedOn`). Adding actual hours cannot rewrite it.

## Acceptance mapping
- "Create a plan with 2 hours at USD 50/hour and USD 30 materials" →
  `New intake` dialog (title, client, material, hourly rate 50, planned hours 2,
  materials budget 30). The dialog creates the piece and its first plan stage.
- "show a USD 130 estimate" → ledger Original estimate = 2.00 h × 50 + 30 = 130.
- "record an additional hour and report USD 180 actual cost" →
  `Record 1 h extra` appends a stage with actual 1 h; actual = 3 h × 50 + 30.
- "preserving the original estimate" → frozen snapshot never recomputed.
- "Save, reopen and verify the stage history and comparison" → ORDA persisted
  rows, strip ordered by sequence, ledger derived from saved rows.

## Data model
See README for the table/field list. Three business tables (`StudioClients`,
`RestorationPieces`, `TreatmentStages`) and one technical table (`StudioMeta`)
for the seed marker and tutorial progress (kept out of business records).

## Assumptions
- One currency (USD) and one hourly rate per piece.
- Materials are a budget line, edited on the piece; labour is recorded per
  stage as actual hours.
- Photographs are deferred; before/after is captured as condition notes plus an
  original material palette swatch.

## As built

- **Plan baseline → actual.** The intake plan stage is created with
  `plannedHours = planned` and `actualHours = planned`, so the ledger's Actual
  to date starts from the plan (USD 130 for the acceptance example) and the
  quote never moves. The operator revises a stage's actual hours in *Edit
  stage…* as the work really goes; *Record 1 h extra* appends the extra hour as
  a new stage (planned 0, actual 1, status done) — 3 h × 50 + 30 = USD 180.
- **Ledger is derived, never stored.** `Cost_Summary` computes the estimate
  snapshot, the current plan and the actual total from the saved rows each
  refresh; the two progress bars are percent-of-larger so they stay comparable
  at any amount.
- **Palette is stored as data.** `WB_Palette(materialKey)` returns the swatch
  colour and note for Walnut, Oak, Rosewood, Mahogany, Cherry, Ash, Brass,
  Linen (neutral fallback); the form stacks one rectangle per material and
  `WB_Refresh` toggles visibility — no colour parsing in 4D code.
- **Tutorial is real data.** `StudioMeta` holds `seedVersion`, `tutorialStep`,
  `tutorialDone`; the tour resumes where the operator stopped and can be
  replayed from *Tutorial* or Studio ▸ Tutorial.
- **QA harness in the project.** `compileTest`, `QA_Scenario`, `QA_Verify`,
  `QA_Seed`, `QA_Check` and the generic `dialog_screenshot` chain methods are
  test-only entry points (invisible in method lists); `scripts/build_forms.py`
  regenerates the form JSON files so the layout is reviewable as data.
