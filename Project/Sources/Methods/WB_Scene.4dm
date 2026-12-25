//%attributes = {"invisible":true}
// Before/After workbench text for the selected piece.
#DECLARE()
var $piece : Object
If (Form.selectedPieceID=0)
	Form.sceneHeading:=""
	Form.sceneText:="Select a piece to see its condition and its outcome."
Else
	$piece:=ds.RestorationPieces.get(Form.selectedPieceID)
	If ($piece=Null)
		Form.sceneHeading:=""
		Form.sceneText:="Select a piece to see its condition and its outcome."
	Else
		If (Form.showingAfter=True)
			Form.sceneHeading:="AFTER · OUTCOME"
			If (Trim(String($piece.outcomeNote))="")
				Form.sceneText:="No outcome note yet. Use Edit piece… to record how the piece leaves the bench."
			Else
				Form.sceneText:=$piece.outcomeNote
			End if
		Else
			Form.sceneHeading:="BEFORE · CONDITION AT INTAKE"
			If (Trim(String($piece.conditionNote))="")
				Form.sceneText:="No intake condition note recorded."
			Else
				Form.sceneText:=$piece.conditionNote
			End if
		End if
	End if
End if
