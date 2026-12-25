//%attributes = {"invisible":true}
// Second process: re-reads the saved data by itself (a true reopen) and
// checks the persisted plan, estimate and stage history.
#DECLARE()
var $checks : Collection:=New collection()
var $raw : Text
var $prev : Object
var $pieceID : Integer:=0
var $piece : Object
var $stageSel : Object
var $sum : Object
var $c : Object
var $allPass : Boolean:=True
var $report : Object
$raw:=File("/PACKAGE/qa_result.json").getText()
$prev:=JSON Parse($raw)
$pieceID:=$prev.pieceID
$piece:=ds.RestorationPieces.get($pieceID)
QA_Check($checks; "piece survives a reopen"; True; ($piece#Null))
$sum:=Cost_Summary($piece)
QA_Check($checks; "reopened estimate total stays 130"; 130; $sum.estimateTotal)
QA_Check($checks; "reopened actual hours = 3"; 3; $sum.actualHours)
QA_Check($checks; "reopened actual total = 180"; 180; $sum.actualTotal)
QA_Check($checks; "reopened variance = +50"; 50; $sum.variance)
$stageSel:=ds.TreatmentStages.query("pieceID = :1"; $pieceID).orderBy("sequence ASC")
QA_Check($checks; "reopened stage history has two rows"; 2; $stageSel.length)
QA_Check($checks; "reopened first stage name"; "Assessment & treatment plan"; $stageSel[0].stageName)
QA_Check($checks; "reopened first stage planned hours"; 2; $stageSel[0].plannedHours)
QA_Check($checks; "reopened second stage name"; "Additional labour"; $stageSel[1].stageName)
QA_Check($checks; "reopened second stage actual hour"; 1; $stageSel[1].actualHours)
QA_Check($checks; "reopened piece title"; "QA walnut stool (re-edited)"; $piece.title)
For each ($c; $checks)
	If (Not($c.pass))
		$allPass:=False
	End if
End for each
$report:=New object("allPass"; $allPass; "pieceID"; $pieceID; "checks"; $checks; "ranOn"; String(Current date))
File("/PACKAGE/qa_reopen.json").setText(JSON Stringify($report))
QUIT 4D
