// StageDoneBtn — Mark the selected stage done
If (Form.selectedStageID>0)
	If (WB_StageDone(Form.selectedStageID))
		WB_Refresh()
	End if
End if
