// RecordExtraBtn — Record 1 h extra labour
var $stageID : Integer
$stageID:=WB_RecordExtra(Form.selectedPieceID)
If ($stageID>0)
	Form.selectedStageID:=$stageID
	WB_Refresh()
End if
