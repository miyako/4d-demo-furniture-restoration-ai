# Atelier No.7 — Furniture Restoration Workbench

A 4D 21.3 LTS project for a furniture restoration studio. It connects client
pieces, a chronological treatment strip, before/after condition notes, a
material palette and an **original-estimate-versus-actual-cost ledger**.

## Launch

Requirements: macOS, 4D 21.3 LTS (`/Applications/4D 21.3 LTS (100719)/4D.app`).

**In 4D Studio (recommended for review):**

1. Open `4D.app`, then open `Project/FurnitureRestoration.4DProject`.
2. If 4D asks for a data file, accept its default local data file.
3. The database method `onStartup` → `App_Start` seeds four sample pieces (if the
   file is empty) and opens the **Workbench** window. Close the window to quit.

**From a terminal** (creates a fresh data file, seeds it and opens the window):

```sh
cd <this folder>
"/Applications/4D 21.3 LTS (100719)/4D.app/Contents/MacOS/4D" \
  --project "$PWD/Project/FurnitureRestoration.4DProject" \
  --data "$PWD/Data/workbench.4DD" --create-data
```

`Data/` is gitignored; on first launch the database seeds itself.

## The acceptance scenario in the app

1. **＋ New intake** (left rail). Client name, piece title, item type, material
   `Walnut`, hourly rate **50**, planned hours **2**, materials budget **30** →
   **Save**.
2. The right-hand **Estimate ledger** shows the frozen **Original estimate**:
   `Labour 2.00 h × $ 50.00 / h = $ 100.00`, `Materials $ 30.00`, **$ 130.00**.
   The plan stage is in the treatment strip with 2.00 h planned and 2.00 h
   actual (the plan is the baseline; edit the actual as the work proceeds).
3. Press **Record 1 h extra**. A new stage *Additional labour* (0 planned,
   1.00 actual) is appended. The ledger now reads **Actual to date $ 180.00**
   while the Original estimate still reads **$ 130.00** (`variance + $ 50.00`).
4. Close the window, launch again (or hit **Refresh**): the stage history and
   the comparison are still there. `Data/` persists on disk.

Other gestures: select a stage → **Edit stage…** (hours, status, note),
**Mark done**, **Delete** (with confirmation); **Add stage** plans a new stage;
**Edit piece…** edits description, actual materials and the outcome note but
never the frozen estimate; **Before / After** flips the workbench panel;
**Tutorial** replays the five-step guided tour (also Studio ▸ Tutorial).

## What is here

| Path | Contents |
|---|---|
| `Project/FurnitureRestoration.4DProject` | project anchor (compatibility 2103) |
| `Project/Sources/catalog.4DCatalog` | 4 tables: StudioClients, RestorationPieces, TreatmentStages, StudioMeta + relations |
| `Project/Sources/Forms/Workbench/` | the three-pane workbench form + object methods |
| `Project/Sources/Forms/PieceEditor/` | intake / edit dialog |
| `Project/Sources/Forms/StageEditor/` | stage plan dialog |
| `Project/Sources/Forms/Tutorial/` | five-step guided tour |
| `Project/Sources/Methods/` | business rules + Workbench helpers + QA harness |
| `scripts/build_forms.py` | regenerates the four `.4DForm` JSON files (reviewable layout as data) |
| `DESIGN.md` | two interaction sketches, chosen concept, data model |
| `TRIAL_NOTES.md` | working notes, validation results, outcome |

## Business rules (single source)

| Method | Rule |
|---|---|
| `Piece_Create` / `Piece_Update` | intake freezes the estimate (`estimateHours`, `estimateRate`, `estimateMaterials`, `estimateTotal`, `estimateSavedOn`); `Piece_Update` can never write those fields. The intake plan stage seeds actual hours from the plan. |
| `Stage_Save` | validates a stage (name, material, hours ≥ 0, status ∈ planned/inProgress/done) and saves it. |
| `WB_RecordExtra` | appends an *Additional labour* stage with 1.00 actual hour / 0.00 planned. |
| `Cost_Summary` | computes estimate, current plan, actual hours/labour/materials/total and variance from the strip. The ledger never stores a computed total. |
| `SEED_Ensure` | seeds four clients, four pieces and ten stages once (guarded by an empty database + `StudioMeta.seedVersion`). |

## Quality checks (headless, reproducible)

```sh
# syntax: whole project
tools/4dlsp/tool4d-lsp-stdio check-syntax --workspace Project --dataless true --skip-onstartup true

# compile: success + zero errors
rm -f compile.json
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/FurnitureRestoration.4DProject" \
  --startup-method=compileTest --dataless --skip-onstartup
cat compile.json

# acceptance scenario (33 checks) on a fresh data file, then reopen in a
# second process (11 checks)
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/FurnitureRestoration.4DProject" \
  --data "$PWD/Data/qa.4DD" --create-data \
  --startup-method=QA_Scenario --skip-onstartup
cat qa_result.json
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/FurnitureRestoration.4DProject" \
  --data "$PWD/Data/qa.4DD" \
  --startup-method=QA_Verify --skip-onstartup
cat qa_reopen.json
```

`QA_Scenario` drives the same project methods the buttons call
(`Piece_Create`, `WB_RecordExtra`, `WB_StageDrop`, `Stage_Save`, `Cost_Summary`),
then `QA_Verify` is a second process that re-reads the saved data — a true
reopen — and asserts the estimate stayed USD 130.00, the actual moved to
USD 180.00, and the two-row stage history is still there.

State this project does **not** contain: payment collection, accounting
integration, automated appraisal, uploaded photographs (photos are represented
by the before/after condition notes and material swatches), multi-user access.
