#!/usr/bin/env python3
"""Writes the four .4DForm files of the Atelier No.7 workbench.

Kept in the repository so the form layout is reviewable as data. Validated
separately with the canonical 4dform schema validator (tools/4dform/boon).
"""
import json
import os

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Project", "Sources", "Forms")

INK = "#2B2118"
MUTED = "#6E6257"
PAPER = "#F7F3EC"
CARD = "#F8F4EC"
LINE = "#E0D6C6"
ACCENT = "#8C3B2E"
HEADER = "#2F231B"
CREAM = "#F3E8D6"
GOLD = "#C9A227"


def form(title, w, h, events, extra=None):
    d = {
        "$4d": {"version": "1", "kind": "form"},
        "windowSizingX": "fixed",
        "windowSizingY": "fixed",
        "windowMinWidth": w,
        "windowMinHeight": h,
        "windowMaxWidth": w,
        "windowMaxHeight": h,
        "rightMargin": 0,
        "bottomMargin": 0,
        "colorScheme": "light",
        "events": events,
        "windowTitle": title,
        "destination": "detailScreen",
        "method": "method.4dm",
        "menuBar": "Studio Menu",
    }
    if extra:
        d.update(extra)
    return d


def rect(left, top, width, height, fill, stroke=None, radius=0, name=""):
    o = {"type": "rectangle", "left": left, "top": top, "width": width, "height": height, "fill": fill}
    if stroke:
        o["stroke"] = stroke
        o["strokeWidth"] = 1
    if radius:
        o["borderRadius"] = radius
    return o


def label(text, left, top, width, height, size=12, color=INK, bold=False, align="left"):
    o = {"type": "text", "text": text, "left": left, "top": top, "width": width, "height": height,
         "fontSize": size, "stroke": color, "textAlign": align}
    if bold:
        o["fontWeight"] = "bold"
    return o


def display(name, ds, left, top, width, height, size=12, color=INK, bold=False, multiline=False,
            align="left", enterable=False, fill="#FFFEFC"):
    """A read-only input showing a bound value (dynamic text uses input, not text)."""
    o = {"type": "input", "dataSource": ds, "dataSourceTypeHint": "text", "left": left, "top": top,
         "width": width, "height": height, "fontSize": size, "stroke": color, "fill": fill,
         "enterable": enterable, "borderStyle": "none", "hideFocusRing": True, "textAlign": align}
    if bold:
        o["fontWeight"] = "bold"
    if multiline:
        o["multiline"] = "yes"
        o["wordwrap"] = "normal"
    else:
        o["multiline"] = "no"
    return o


def field(name, ds, left, top, width, height, hint="text", size=13, multiline=False):
    o = {"type": "input", "dataSource": ds, "dataSourceTypeHint": hint, "left": left, "top": top,
         "width": width, "height": height, "fontSize": size, "stroke": INK, "enterable": True,
         "fill": "#FFFFFF", "borderStyle": "solid", "hideFocusRing": False}
    if multiline:
        o["multiline"] = "yes"
        o["wordwrap"] = "normal"
    else:
        o["multiline"] = "no"
    return o


def button(text, left, top, width, height, method=None, style=None, color=None, bold=False, size=12):
    o = {"type": "button", "text": text, "left": left, "top": top, "width": width, "height": height,
         "fontSize": size, "events": ["onClick"]}
    if method:
        o["method"] = method
    if style:
        o["style"] = style
    if color:
        o["stroke"] = color
    if bold:
        o["fontWeight"] = "bold"
    return o


def listbox(ds, cur_source, left, top, width, height, columns, row_height="28px", events=None):
    cols = []
    for c in columns:
        col = {"name": c["name"], "dataSource": c["data"], "dataSourceTypeHint": "text",
               "width": c["w"], "minWidth": c.get("min", 30), "truncateMode": "none",
               "enterable": False, "horizontalAlign": c.get("align", "left"),
               "header": {"name": "hdr_" + c["name"], "text": c["header"], "truncateMode": "none"}}
        cols.append(col)
    o = {"type": "listbox", "dataSource": ds, "listboxType": "collection", "currentItemSource": cur_source,
         "left": left, "top": top, "width": width, "height": height, "resizingMode": "legacy",
         "rowHeight": row_height, "verticalAlign": "middle", "selectionMode": "single",
         "showHeaders": True, "headerHeight": "24px", "hideExtraBlankRows": True,
         "horizontalLineStroke": "#E8DFD0", "verticalLineStroke": "#E8DFD0",
         "scrollbarVertical": "visible", "scrollbarHorizontal": "hidden", "columns": cols}
    if events:
        o["events"] = events
    return o


def progress(ds, left, top, width, height):
    # Percent-of-larger bar: the ledger supplies Form.estimateBarPct /
    # Form.actualBarPct already normalised against the larger of the two, so
    # the two bars are directly comparable. 0-100 is a fixed schema number.
    return {"type": "progress", "dataSource": ds, "dataSourceTypeHint": "number", "min": 0,
            "max": 100, "left": left, "top": top, "width": width, "height": height,
            "enterable": False, "stroke": ACCENT}


# --------------------------------------------------------------------------
# 1. Workbench
# --------------------------------------------------------------------------
wb = form("Atelier No.7 — Restoration Workbench", 1440, 880, ["onLoad"])
wbo = {}

wbo["HeaderBand"] = rect(0, 0, 1440, 72, HEADER)
wbo["BrandMark"] = label("ATELIER No.7", 24, 10, 320, 32, 24, CREAM, True)
wbo["BrandSub"] = label("Furniture restoration workbench   ·   USD", 26, 44, 420, 16, 12, "#C9B79F")
wbo["TutorialBtn"] = button("Tutorial", 1302, 20, 110, 32, None, "toolbar", CREAM)
wbo["RefreshBtn"] = button("Refresh", 1212, 20, 84, 32, None, "toolbar", CREAM)

# Left rail — pieces
wbo["RailPanel"] = rect(0, 72, 300, 808, PAPER)
wbo["RailTitle"] = label("PIECES", 24, 88, 200, 18, 11, MUTED, True)
wbo["PieceList"] = listbox("Form.pieces", "Form.pickedPiece", 16, 112, 268, 640,
                           [dict(name="pieceCode", data="This.pieceCode", w=92, min=70, header="REF"),
                            dict(name="title", data="This.title", w=160, min=90, header="PIECE")],
                           events=["onSelectionChange"])
wbo["NewIntakeBtn"] = button("＋ New intake", 16, 768, 130, 34, None, "regular", INK, True)
wbo["EditPieceBtn"] = button("Edit piece…", 154, 768, 130, 34, None, "regular", INK)
wbo["RailFootnote"] = label("Each piece keeps its frozen quote\nnext to its live actual cost.", 16, 814, 268, 40, 11, MUTED)

# Middle — piece header, treatment strip, workbench
wbo["CentrePanel"] = rect(300, 72, 710, 808, "#FFFEFC")
wbo["PieceTitle"] = display("Form.pieceTitle", "Form.pieceTitle", 320, 84, 668, 32, 20, INK, True)
wbo["PieceSubline"] = display("Form.pieceSubline", "Form.pieceSubline", 320, 118, 668, 18, 12, MUTED)
wbo["StripTitle"] = label("TREATMENT STRIP  ·  CHRONOLOGICAL", 320, 148, 400, 16, 11, MUTED, True)
wbo["StageList"] = listbox("Form.stages", "Form.pickedStage", 320, 170, 668, 236,
                           [dict(name="seqText", data="This.seqText", w=36, min=30, header="#", align="center"),
                            dict(name="stageName", data="This.stageName", w=190, min=120, header="STAGE"),
                            dict(name="materialLabel", data="This.materialLabel", w=96, min=60, header="MATERIAL"),
                            dict(name="plannedText", data="This.plannedText", w=70, min=56, header="PLAN H", align="right"),
                            dict(name="actualText", data="This.actualText", w=72, min=56, header="ACTUAL H", align="right"),
                            dict(name="statusLabel", data="This.statusLabel", w=86, min=60, header="STATUS"),
                            dict(name="recordedText", data="This.recordedText", w=96, min=70, header="RECORDED")],
                           row_height="30px", events=["onSelectionChange"])
wbo["RecordExtraBtn"] = button("Record 1 h extra", 320, 416, 150, 32, None, "regular", INK, True)
wbo["AddStageBtn"] = button("Add stage", 478, 416, 100, 32, None, "regular", INK)
wbo["EditStageBtn"] = button("Edit stage…", 586, 416, 100, 32, None, "regular", INK)
wbo["StageDoneBtn"] = button("Mark done", 694, 416, 96, 32, None, "regular", INK)
wbo["StageDeleteBtn"] = button("Delete", 798, 416, 84, 32, None, "regular", ACCENT)

wbo["SceneCard"] = rect(320, 460, 668, 396, CARD, LINE, 10)
wbo["ShowBeforeBtn"] = button("Before", 336, 474, 110, 30, None, "regular", INK, True)
wbo["ShowAfterBtn"] = button("After", 454, 474, 110, 30, None, "regular", INK)
wbo["SceneHeading"] = display("Form.sceneHeading", "Form.sceneHeading", 580, 474, 390, 30, 12, ACCENT, True)
wbo["SceneText"] = display("Form.sceneText", "Form.sceneText", 336, 516, 490, 320, 13, INK, False, True)

# Material palette — one swatch rectangle per material, all stacked; the active
# one is made visible by WB_Refresh (no colour parsing in 4D code).
PALETTE = [("Walnut", "#6B4423"), ("Oak", "#B98A52"), ("Rosewood", "#5B2A22"), ("Mahogany", "#7A2E1D"),
           ("Cherry", "#9C4A32"), ("Ash", "#D9C39B"), ("Brass", "#B08D3F"), ("Linen", "#D8CDB8")]
for k, fill in PALETTE:
    sw = rect(852, 516, 122, 122, fill, None, 10)
    sw["visibility"] = "hidden"
    wbo["Swatch" + k] = sw
wbo["PaletteTitle"] = label("MATERIAL PALETTE", 852, 646, 130, 14, 10, MUTED, True)
wbo["PaletteName"] = display("Form.paletteName", "Form.paletteName", 852, 662, 130, 24, 15, INK, True)
wbo["PaletteNote"] = display("Form.paletteNote", "Form.paletteNote", 852, 690, 130, 120, 11, MUTED, False, True)

# Right rail — estimate ledger
wbo["LedgerPanel"] = rect(1010, 72, 430, 808, PAPER)
wbo["LedgerTitle"] = label("ESTIMATE LEDGER", 1034, 88, 300, 18, 11, MUTED, True)

wbo["EstCaption"] = label("ORIGINAL ESTIMATE  ·  FROZEN", 1034, 116, 380, 16, 10, ACCENT, True)
wbo["EstLine1"] = display("Form.estLine1", "Form.estLine1", 1034, 136, 382, 20, 12, INK)
wbo["EstLine2"] = display("Form.estLine2", "Form.estLine2", 1034, 155, 382, 20, 12, INK)
wbo["EstLine3"] = display("Form.estLine3", "Form.estLine3", 1034, 174, 382, 20, 12, INK)
wbo["EstimateTotalText"] = display("Form.estimateTotalText", "Form.estimateTotalText", 1034, 198, 382, 34, 24, INK, True)
wbo["EstSavedText"] = display("Form.estSavedText", "Form.estSavedText", 1034, 232, 382, 18, 11, MUTED)

wbo["ActCaption"] = label("ACTUAL TO DATE", 1034, 264, 380, 16, 10, ACCENT, True)
wbo["ActLine1"] = display("Form.actualLine1", "Form.actualLine1", 1034, 284, 382, 20, 12, INK)
wbo["ActLine2"] = display("Form.actualLine2", "Form.actualLine2", 1034, 303, 382, 20, 12, INK)
wbo["ActLine3"] = display("Form.actualLine3", "Form.actualLine3", 1034, 322, 382, 20, 12, INK)
wbo["ActualTotalText"] = display("Form.actualTotalText", "Form.actualTotalText", 1034, 346, 382, 34, 24, INK, True)

wbo["EstimateBar"] = progress("Form.estimateBarPct", 1034, 392, 382, 12)
wbo["ActualBar"] = progress("Form.actualBarPct", 1034, 410, 382, 12)
wbo["BarLegend"] = label("original estimate", 1034, 426, 200, 14, 10, MUTED)
wbo["BarLegend2"] = label("actual to date", 1034, 442, 200, 14, 10, MUTED)
wbo["VarianceText"] = display("Form.varianceText", "Form.varianceText", 1034, 468, 382, 30, 14, INK, True)
wbo["CurrentPlanText"] = display("Form.currentPlanText", "Form.currentPlanText", 1034, 500, 382, 20, 12, MUTED)

wbo["HistoryTitle"] = label("TREATMENT LOG", 1034, 540, 380, 16, 10, ACCENT, True)
wbo["HistoryText"] = display("Form.historyText", "Form.historyText", 1034, 560, 382, 60, 12, INK, False, True)
wbo["LedgerFootnote"] = label("The quote is frozen at intake.\nActual follows the hrs you record on the strip.", 1034, 640, 382, 44, 11, MUTED)
wbo["TutorialHint"] = label("First time here?  Press Tutorial in the header.\nOr use Studio ▸ Tutorial in the menu bar.", 1034, 700, 382, 40, 11, MUTED)

for _n in ("EstLine1", "EstLine2", "EstLine3", "EstimateTotalText", "EstSavedText",
           "ActLine1", "ActLine2", "ActLine3", "ActualTotalText", "VarianceText",
           "CurrentPlanText", "HistoryText"):
    wbo[_n]["fill"] = PAPER
for _n in ("SceneHeading", "SceneText", "PaletteName", "PaletteNote"):
    wbo[_n]["fill"] = CARD

wb["pages"] = [{"objects": {}}, {"objects": wbo}]

# --------------------------------------------------------------------------
# 2. StageEditor dialog (560 x 470)
# --------------------------------------------------------------------------
se = form("Stage", 560, 470, ["onLoad"])
seo = {}
seo["DialogBack"] = rect(0, 0, 560, 470, "#FFFEFC")
seo["DialogBand"] = rect(0, 0, 560, 52, HEADER)
seo["Heading"] = display("Form.heading", "Form.heading", 20, 12, 520, 28, 16, CREAM, True)
seo["LblStageName"] = label("Stage name", 24, 68, 200, 16, 11, MUTED, True)
seo["StageName"] = field("StageName", "Form.stageName", 24, 86, 512, 30)
seo["LblMaterial"] = label("Material (studio palette: Walnut, Oak, Rosewood, Mahogany, Cherry, Ash, Brass, Linen)", 24, 124, 512, 16, 11, MUTED, True)
seo["MaterialLabel"] = field("MaterialLabel", "Form.materialLabel", 24, 142, 512, 30)
seo["LblPlan"] = label("Planned hours", 24, 182, 200, 16, 11, MUTED, True)
seo["PlannedHours"] = field("PlannedHours", "Form.plannedHours", 24, 200, 160, 30, "number")
seo["LblActual"] = label("Actual hours", 208, 182, 200, 16, 11, MUTED, True)
seo["ActualHours"] = field("ActualHours", "Form.actualHours", 208, 200, 160, 30, "number")
seo["LblStatus"] = label("Status", 388, 182, 160, 16, 11, MUTED, True)
seo["StatusLabel"] = display("Form.statusLabel", "Form.statusLabel", 388, 200, 148, 24, 13, ACCENT, True)
seo["StatusPlannedBtn"] = button("Planned", 24, 248, 92, 30, None, "regular", INK)
seo["StatusProgressBtn"] = button("In progress", 124, 248, 110, 30, None, "regular", INK)
seo["StatusDoneBtn"] = button("Done", 242, 248, 86, 30, None, "regular", INK)
seo["LblNote"] = label("Note", 24, 290, 300, 16, 11, MUTED, True)
seo["Note"] = field("Note", "Form.note", 24, 308, 512, 66, "text", 13, True)
seo["ErrorText"] = display("Form.errorText", "Form.errorText", 24, 380, 512, 30, 12, ACCENT, True, True)
seo["SaveBtn"] = button("Save stage", 376, 418, 160, 36, None, "regular", INK, True)
seo["CancelBtn"] = button("Cancel", 288, 418, 80, 36, None, "regular", INK)
se["pages"] = [{"objects": {}}, {"objects": seo}]

# --------------------------------------------------------------------------
# 3. PieceEditor dialog (640 x 620)
# --------------------------------------------------------------------------
pe = form("Piece", 640, 620, ["onLoad"])
peo = {}
peo["DialogBack"] = rect(0, 0, 640, 620, "#FFFEFC")
peo["DialogBand"] = rect(0, 0, 640, 52, HEADER)
peo["Heading"] = display("Form.heading", "Form.heading", 20, 12, 600, 28, 16, CREAM, True)
peo["LblClientName"] = label("Client name", 24, 68, 300, 16, 11, MUTED, True)
peo["ClientName"] = field("ClientName", "Form.clientName", 24, 86, 592, 30)
peo["LblTitle"] = label("Piece title", 24, 126, 300, 16, 11, MUTED, True)
peo["Title"] = field("Title", "Form.title", 24, 144, 592, 30)
peo["LblItemType"] = label("Item type", 24, 184, 300, 16, 11, MUTED, True)
peo["ItemType"] = field("ItemType", "Form.itemType", 24, 202, 280, 30)
peo["LblMaterial"] = label("Primary material", 320, 184, 300, 16, 11, MUTED, True)
peo["MaterialLabel"] = field("MaterialLabel", "Form.materialLabel", 320, 202, 296, 30)
peo["PlanIntro"] = label("PLAN FOR THE FIRST VISIT  ·  this freezes the original estimate", 24, 244, 592, 16, 10, ACCENT, True)
peo["LblHourlyRate"] = label("Hourly rate (USD)", 24, 264, 200, 16, 11, MUTED, True)
peo["HourlyRate"] = field("HourlyRate", "Form.hourlyRate", 24, 282, 180, 30, "number")
peo["LblPlannedHours"] = label("Planned hours", 220, 264, 200, 16, 11, MUTED, True)
peo["PlannedHours"] = field("PlannedHours", "Form.plannedHours", 220, 282, 180, 30, "number")
peo["LblEstimateMaterials"] = label("Materials budget (USD)", 416, 264, 200, 16, 11, MUTED, True)
peo["EstimateMaterials"] = field("EstimateMaterials", "Form.estimateMaterials", 416, 282, 200, 30, "number")
peo["LockNote"] = label("The original estimate is frozen at intake and cannot be edited here.\nOnly the descriptive fields and actual materials can change.", 24, 244, 592, 40, 11, MUTED)
peo["LblConditionNote"] = label("Condition at intake (Before)", 24, 326, 300, 16, 11, MUTED, True)
peo["ConditionNote"] = field("ConditionNote", "Form.conditionNote", 24, 344, 592, 86, "text", 13, True)
peo["LblMaterialActual"] = label("Actual materials spent (USD)", 24, 440, 300, 16, 11, MUTED, True)
peo["MaterialActual"] = field("MaterialActual", "Form.materialActual", 24, 458, 200, 30, "number")
peo["LblOutcomeNote"] = label("Outcome / After note", 244, 440, 380, 16, 11, MUTED, True)
peo["OutcomeNote"] = field("OutcomeNote", "Form.outcomeNote", 244, 458, 372, 60, "text", 13, True)
peo["ErrorText"] = display("Form.errorText", "Form.errorText", 24, 540, 592, 30, 12, ACCENT, True, True)
peo["SaveBtn"] = button("Save", 456, 572, 160, 36, None, "regular", INK, True)
peo["CancelBtn"] = button("Cancel", 368, 572, 80, 36, None, "regular", INK)
pe["pages"] = [{"objects": {}}, {"objects": peo}]

# --------------------------------------------------------------------------
# 4. Tutorial dialog (620 x 440)
# --------------------------------------------------------------------------
tu = form("Tutorial", 620, 440, ["onLoad"])
tuo = {}
tuo["DialogBack"] = rect(0, 0, 620, 440, "#FFFEFC")
tuo["DialogBand"] = rect(0, 0, 620, 60, HEADER)
tuo["Heading"] = display("Form.heading", "Form.heading", 20, 16, 580, 28, 16, CREAM, True)
tuo["StepText"] = display("Form.stepText", "Form.stepText", 24, 80, 572, 276, 14, INK, False, True)
tuo["NextBtn"] = button("Next →", 472, 380, 124, 36, None, "regular", INK, True)
tuo["BackBtn"] = button("← Back", 360, 380, 104, 36, None, "regular", INK)
tuo["CloseBtn"] = button("Close", 272, 380, 80, 36, None, "regular", INK)
tu["pages"] = [{"objects": {}}, {"objects": tuo}]


def wire(name, data):
    """Bind every object that has an ObjectMethods/<ObjectName>.4dm file."""
    objs = data["pages"][1]["objects"]
    om = os.path.join(ROOT, name, "ObjectMethods")
    for key, obj in objs.items():
        if os.path.isfile(os.path.join(om, key + ".4dm")):
            obj["method"] = "ObjectMethods/" + key + ".4dm"
    return data


def write(name, data):
    data = wire(name, data)
    folder = os.path.join(ROOT, name)
    os.makedirs(folder, exist_ok=True)
    path = os.path.join(folder, "form.4DForm")
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    print("wrote", path, len(data["pages"][1]["objects"]), "objects")


write("Workbench", wb)
write("StageEditor", se)
write("PieceEditor", pe)
write("Tutorial", tu)
