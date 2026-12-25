//%attributes = {"invisible":true}
// Opens the StageEditor dialog for the selected piece. $stageID=0 adds a stage.
#DECLARE($stageID : Integer)
var $data : Object
var $st : Object
var $piece : Object
var $sel : Object
var $next : Integer:=1
var $w : Integer
$piece:=ds.RestorationPieces.get(Form.selectedPieceID)
If ($piece=Null)
	return
End if
If ($stageID>0)
	$st:=ds.TreatmentStages.get($stageID)
	If ($st=Null)
		return
	End if
	$data:=New object("heading"; "Edit stage"; "stageID"; $stageID; "pieceID"; $piece.ID; "nextSequence"; 0)
	$data.stageName:=$st.stageName
	$data.materialLabel:=$st.materialKey
	$data.plannedHours:=$st.plannedHours
	$data.actualHours:=$st.actualHours
	$data.statusKey:=$st.statusKey
	$data.note:=$st.note
Else
	$sel:=ds.TreatmentStages.query("pieceID = :1"; $piece.ID)
	If ($sel.length>0)
		$next:=Num($sel.max("sequence"))+1
	End if
	$data:=New object("heading"; "Add treatment stage"; "stageID"; 0; "pieceID"; $piece.ID; "nextSequence"; $next)
	$data.stageName:=""
	$data.materialLabel:=$piece.materialKey
	$data.plannedHours:=0
	$data.actualHours:=0
	$data.statusKey:="planned"
	$data.note:=""
End if
$data.errorText:=""
$data.statusLabel:=WB_StatusLabel($data.statusKey)
$w:=Open form window("StageEditor"; Plain form window; 560; 470)
SET WINDOW RECT(420; 200; 980; 670)
DIALOG("StageEditor"; $data)
CLOSE WINDOW($w)
If (OK=1)
	WB_Refresh()
End if
