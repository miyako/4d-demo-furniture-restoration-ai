//%attributes = {"invisible":true}
// Headless acceptance scenario (tool4d --startup-method=QA_Scenario).
// Drives the same business methods the workbench buttons call, on a fresh
// data file, and writes qa_result.json next to Project/.
#DECLARE()
var $checks : Collection:=New collection()
var $seed : Boolean
var $v : Object
var $pieceID : Integer:=0
var $stageID : Integer:=0
var $piece : Object
var $sum : Object
var $stageSel : Object
var $st : Object
var $c : Object
var $allPass : Boolean:=True
var $okDrop : Boolean:=False
var $report : Object

$seed:=SEED_Ensure()
QA_Check($checks; "seed ensures the sample studio data"; True; $seed)

// 1. Create a plan: 2 h at USD 50/h + USD 30 materials.
$v:=New object("clientName"; "QA Scenario Client"; "title"; "QA walnut stool"; "itemType"; "Stool"; "materialLabel"; "Walnut"; "hourlyRate"; 50; "plannedHours"; 2; "estimateMaterials"; 30; "conditionNote"; "QA intake condition."; "outcomeNote"; ""; "materialActual"; 30; "errorText"; "")
$pieceID:=Piece_Create($v)
QA_Check($checks; "intake creates a piece (ID > 0)"; True; ($pieceID>0))
If ($pieceID=0)
	$report:=New object("allPass"; False; "failure"; "intake failed: "+String($v.errorText); "checks"; $checks)
	File("/PACKAGE/qa_result.json").setText(JSON Stringify($report))
	QUIT 4D
End if
$piece:=ds.RestorationPieces.get($pieceID)
QA_Check($checks; "estimate hours"; 2; $piece.estimateHours)
QA_Check($checks; "estimate rate"; 50; $piece.estimateRate)
QA_Check($checks; "estimate materials"; 30; $piece.estimateMaterials)
QA_Check($checks; "estimate total = 2 h x 50 + 30 = 130"; 130; $piece.estimateTotal)
QA_Check($checks; "estimate snapshot is frozen with a date"; True; ($piece.estimateSavedOn#Null))

// The first plan stage carries the planned hours.
$stageSel:=ds.TreatmentStages.query("pieceID = :1"; $pieceID).orderBy("sequence ASC")
QA_Check($checks; "intake creates one plan stage"; 1; $stageSel.length)
$st:=$stageSel.first()
QA_Check($checks; "plan stage planned hours"; 2; $st.plannedHours)
QA_Check($checks; "plan stage authoritative actual starts from the plan"; 2; $st.actualHours)

// 2. Record an additional hour (the Record 1 h extra button calls this).
$stageID:=WB_RecordExtra($pieceID)
QA_Check($checks; "record extra hour creates a stage"; True; ($stageID>0))

$sum:=Cost_Summary($piece)
QA_Check($checks; "actual hours = 3"; 3; $sum.actualHours)
QA_Check($checks; "actual labour = 3 h x 50 = 150"; 150; $sum.actualLabour)
QA_Check($checks; "actual materials unchanged = 30"; 30; $sum.actualMaterials)
QA_Check($checks; "actual total = 180"; 180; $sum.actualTotal)
QA_Check($checks; "original estimate total is preserved = 130"; 130; $sum.estimateTotal)

// 3. Save + reopen (a second on-disk read, then QA_Verify in a new process).
$piece:=ds.RestorationPieces.get($pieceID)
$piece.title:="QA walnut stool"
QA_Check($checks; "saving the edited piece succeeds"; True; $piece.save().success)

// 4. Stage history survives in chronological order.
$stageSel:=ds.TreatmentStages.query("pieceID = :1"; $pieceID).orderBy("sequence ASC")
QA_Check($checks; "stage history has two rows"; 2; $stageSel.length)
QA_Check($checks; "first stage name"; "Assessment & treatment plan"; $stageSel[0].stageName)
QA_Check($checks; "second stage name"; "Additional labour"; $stageSel[1].stageName)
QA_Check($checks; "second stage records 1 actual hour"; 1; $stageSel[1].actualHours)
QA_Check($checks; "second stage planned 0 hours"; 0; $stageSel[1].plannedHours)
QA_Check($checks; "second stage status is done"; "done"; $stageSel[1].statusKey)

// 5. Editing the piece cannot rewrite the frozen estimate.
$v:=New object("pieceID"; $pieceID; "title"; "QA walnut stool (re-edited)"; "itemType"; "Stool"; "materialLabel"; "Walnut"; "conditionNote"; "QA edited condition."; "outcomeNote"; "QA outcome."; "materialActual"; 30; "errorText"; "")
QA_Check($checks; "piece edit accepted"; True; Piece_Update($v))
$piece:=ds.RestorationPieces.get($pieceID)
QA_Check($checks; "estimate total still 130 after edit"; 130; $piece.estimateTotal)
QA_Check($checks; "estimate hours still 2 after edit"; 2; $piece.estimateHours)

// 6. Guards.
$v:=New object("clientName"; ""; "title"; "Bad"; "itemType"; "Stool"; "materialLabel"; "Walnut"; "hourlyRate"; 50; "plannedHours"; 2; "estimateMaterials"; 30; "conditionNote"; ""; "errorText"; "")
QA_Check($checks; "intake with no client is refused"; True; (Piece_Create($v)=0))
QA_Check($checks; "refusal explains itself"; "Enter the client's name."; $v.errorText)
$v:=New object("stageID"; 0; "pieceID"; $pieceID; "nextSequence"; 9; "stageName"; "Bad hours"; "materialLabel"; "Walnut"; "plannedHours"; -2; "actualHours"; 1; "statusKey"; "planned"; "note"; ""; "errorText"; "")
QA_Check($checks; "negative planned hours refused"; False; Stage_Save($v))

// 7. Deleting a recorded stage returns the actual total to the remaining strip.
//    (A separate piece, so the acceptance piece stays at USD 180 for reopen.)
var $cleanupID : Integer:=0
var $cleanupStage : Integer:=0
var $cleanupPiece : Object
$v:=New object("clientName"; "QA Cleanup Client"; "title"; "QA cleanup chair"; "itemType"; "Chair"; "materialLabel"; "Oak"; "hourlyRate"; 40; "plannedHours"; 1; "estimateMaterials"; 20; "conditionNote"; ""; "outcomeNote"; ""; "materialActual"; 20; "errorText"; "")
$cleanupID:=Piece_Create($v)
QA_Check($checks; "cleanup piece starts at its plan actual"; 60; Cost_Summary(ds.RestorationPieces.get($cleanupID)).actualTotal)
$cleanupStage:=WB_RecordExtra($cleanupID)
QA_Check($checks; "cleanup extra hour adds 40"; 100; Cost_Summary(ds.RestorationPieces.get($cleanupID)).actualTotal)
$okDrop:=WB_StageDrop($cleanupStage)
$cleanupPiece:=ds.RestorationPieces.get($cleanupID)
QA_Check($checks; "deleting the extra stage works"; True; $okDrop)
QA_Check($checks; "actual total falls back to the plan"; 60; Cost_Summary($cleanupPiece).actualTotal)

For each ($c; $checks)
	If (Not($c.pass))
		$allPass:=False
	End if
End for each

$report:=New object
$report.allPass:=$allPass
$report.pieceID:=$pieceID
$report.clientName:="QA Scenario Client"
$report.checks:=$checks
$report.ranOn:=String(Current date)
File("/PACKAGE/qa_result.json").setText(JSON Stringify($report))
QUIT 4D
