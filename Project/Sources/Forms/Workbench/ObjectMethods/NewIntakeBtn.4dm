// NewIntakeBtn — open the intake dialog, then select the new piece
var $newID : Integer
$newID:=WB_OpenPieceDialog("new"; 0)
If ($newID>0)
	Form.selectedPieceID:=$newID
	Form.selectedStageID:=0
End if
WB_ReloadPieces()
