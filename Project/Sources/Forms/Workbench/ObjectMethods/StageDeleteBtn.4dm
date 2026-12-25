// StageDeleteBtn — confirmation lives here, in the GUI layer
var $stage : Object
If (Form.selectedStageID>0)
	$stage:=ds.TreatmentStages.get(Form.selectedStageID)
	If ($stage#Null)
		CONFIRM("Delete the stage “"+$stage.stageName+"”? Its recorded hours leave the actual total."; "Delete"; "Cancel")
		If (OK=1)
			If (WB_StageDrop(Form.selectedStageID))
				Form.selectedStageID:=0
				WB_Refresh()
			End if
		End if
	End if
End if
