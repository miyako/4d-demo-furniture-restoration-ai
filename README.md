# Atelier No.7 — Furniture Restoration Workbench

> `4d-demo-furniture-restoration-ai` — a fully automated 4D back-office demo built from a business brief.

A 4D back-office app for a furniture restoration studio: pieces, a chronological treatment strip, material palette and a frozen original estimate versus actual-cost ledger.

**Challenge commit:** `4f255538` (original application commit before this README was assembled)
**Brief:** Furniture restoration: material narrative
**Built:** 2026-12-25 on macOS arm64 with 4D 21.3 LTS (build 100719)

## Screenshots

![The Atelier No.7 Workbench running in 4D.](docs/screenshots/workbench.png)

*The Atelier No.7 Workbench running in 4D.*
![Acceptance state: original estimate USD 130 vs actual USD 180.](docs/screenshots/acceptance-130-180.png)

*Acceptance state: original estimate USD 130 vs actual USD 180.*

## Business brief

## 12. Furniture restoration: material narrative

A restoration studio needs to connect client pieces, treatment stages,
photos and estimates. Build intake, a staged work plan and an estimate-to-
completion summary. Consider a before/after workbench with a material palette
and a chronological treatment strip.

**Acceptance:** Create a plan with 2 hours at USD 50/hour and USD 30 materials;
show a USD 130 estimate, record an additional hour and report USD 180 actual
cost while preserving the original estimate. Save, reopen and verify the
stage history and comparison.
**Defer:** Payment collection, accounting integration and automated appraisal.
**Learning focus:** Planned-versus-actual values and durable design history.

## How this project was created — fully automated, from brief to 4D app

This application was produced in one autonomous run of the **`create-new-application-from-brief`** challenge. A human organizer selected the brief, fixed the isolated workspace, pinned the skillset commit, supplied the runtime, deadline, evidence destination and (optionally) an image-generation provider. From that point, the agent did the design, coding, schema, sample data, tutorial, validation and evidence without manual code edits.

The run followed the challenge's own contract:

1. **Preflight** — initialize Git, inspect the target 4D runtime, record the skillset commit and the supported 4D version.
2. **Sketch and design** — summarize the operator and daily pain, sketch two interaction concepts, pick one, and define the smallest valuable end-to-end workflow.
3. **Build** — create the 4D project (catalog, ORDA data layer, forms, startup method, methods, CSS/SVG), deterministic synthetic sample data, non-destructive startup seeding, and an in-app tutorial.
4. **Validate** — run syntax diagnostics, schema/form checks, a real whole-project compile, and runtime acceptance/reopen tests. Each gate is recorded separately; static previews are labelled as previews.
5. **Hand off** — commit source and trial notes, retain sanitized evidence outside the workspace, and report defects, untested paths and limitations honestly.

### Agent and harness

- **Model:** Particle-1 (`freepi/particle`), served by the FreePi provider. One autonomous agent session per brief.
- **Agent harness:** DeepSeek Harness, FreePi Desktop profile (web GUI session).
- **Independence:** the challenge agent was the sole designer and developer. No coding or design was delegated to other agents or models. The optional image-only endpoint was the only permitted external model use; **0 image-generation calls were made** — all artwork is original local SVG/form design.
- **Run date:** 2026-12-25.
- **Skillset:** `miyako/skills` at commit `449dad8f341018fc8cea612004401faccf2012d1` (branch `miyako-application-brief-skill`).

### Skills referenced

The run was governed by `create-new-application-from-brief` and routed implementation and validation through the canonical 4D skills named in its route table, including:

`create-new-application-from-brief`, `4dproject`, `4dtools`, `4dcomponents`, `4dcatalog`, `4dorda`, `4dstartup`, `4dform`, `4dmethods`, `4dcss`, `polish-ui-pass`, `4dlang`, `4dlsp`, `4dcompile-errors`, `4dcli`, `4dlocalise`, `demo-sample-data`, `demo-data-distribution`, `demo-shareable-repo`.

### Run statistics

Measured from the harness session record for this brief (a single turn):

| Metric | Value |
|---|---|
| Total tokens processed | 13,584,555 |
| — uncached input tokens | 321,419 |
| — cached input tokens (cache read) | 13,143,552 |
| — output tokens | 119,584 |
| Actual working time | 34m 9s (model 29m 38s + tools 4m 31s) |
| Agent steps | 147 |
| Agent turns | 1 |

The **actual working time** is the agent's model time plus tool execution time from the harness statistics, not the elapsed wall-clock duration. Token counts include cached prompt reads that dominate long autonomous runs.

### Validation at handoff

- LSP check-syntax: 0 errors, 0 warnings.
- Whole-project compile success with 0 errors and 0 warnings.
- Acceptance scenario 33/33 checks PASS; reopen test 11/11 PASS in a second process.
- Real GUI renders captured; the live capture also caught and fixed a scalar Max() runtime bug.

The application documentation, launch instructions, tutorial, design notes and full validation evidence are preserved in this repository. The original project README follows below.

---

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
