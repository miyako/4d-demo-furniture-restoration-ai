// EditPieceBtn
var $keepID : Integer
$keepID:=WB_OpenPieceDialog("edit"; Form.selectedPieceID)
If ($keepID>0)
	Form.selectedPieceID:=$keepID
End if
WB_ReloadPieces()
