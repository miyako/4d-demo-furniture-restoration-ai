//%attributes = {"invisible":true}
// Opens the PieceEditor dialog. $mode is "new" (intake) or "edit".
// Returns the created or edited piece ID, or 0 when cancelled.
#DECLARE($mode : Text; $pieceID : Integer) -> $resultID : Integer
var $data : Object
var $piece : Object
var $w : Integer
var $titleText : Text
If ($mode="edit")
	$piece:=ds.RestorationPieces.get($pieceID)
	If ($piece=Null)
		return 0
	End if
	$data:=New object("mode"; "edit"; "heading"; "Edit piece"; "pieceID"; $pieceID)
	$data.clientName:=$piece.client.fullName
	$data.title:=$piece.title
	$data.itemType:=$piece.itemType
	$data.materialLabel:=$piece.materialKey
	$data.hourlyRate:=$piece.hourlyRate
	$data.plannedHours:=$piece.estimateHours
	$data.estimateMaterials:=$piece.estimateMaterials
	$data.materialActual:=$piece.materialActual
	$data.conditionNote:=$piece.conditionNote
	$data.outcomeNote:=$piece.outcomeNote
	$titleText:="Edit piece · "+$piece.pieceCode
Else
	$data:=New object("mode"; "new"; "heading"; "New intake"; "pieceID"; 0)
	$data.clientName:=""
	$data.title:=""
	$data.itemType:=""
	$data.materialLabel:="Walnut"
	$data.hourlyRate:=50
	$data.plannedHours:=2
	$data.estimateMaterials:=30
	$data.materialActual:=0
	$data.conditionNote:=""
	$data.outcomeNote:=""
	$titleText:="New intake · plan the first visit"
End if
$data.errorText:=""
$w:=Open form window("PieceEditor"; Plain form window; 640; 620)
SET WINDOW RECT(380; 150; 1020; 770)
DIALOG("PieceEditor"; $data)
CLOSE WINDOW($w)
If (OK=1)
	$resultID:=$data.createdID
End if
