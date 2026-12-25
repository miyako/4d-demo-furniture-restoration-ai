//%attributes = {"invisible":true}
// Evidence helper: builds the acceptance state (2 h x 50 + 30, then one extra
// recorded hour) in a dedicated data file for the GUI capture.
#DECLARE()
var $v : Object
var $id : Integer:=0
var $stage : Integer:=0
$v:=New object("clientName"; "Acceptance Reviewer"; "title"; "Review bench stool"; "itemType"; "Stool"; "materialLabel"; "Walnut"; "hourlyRate"; 50; "plannedHours"; 2; "estimateMaterials"; 30; "conditionNote"; "Loose back rail and a water ring on the seat."; "outcomeNote"; ""; "materialActual"; 30; "errorText"; "")
$id:=Piece_Create($v)
$stage:=WB_RecordExtra($id)
File("/PACKAGE/qa_accept.json").setText(JSON Stringify(New object("pieceID"; $id; "stageID"; $stage)))
QUIT 4D
