//%attributes = {"invisible":true}
// Appends an "Additional labour" stage with 1 recorded hour and 0 planned
// hours. The original estimate snapshot is NOT touched: the extra hour is
// history in the treatment strip, and the actual total follows the strip.
#DECLARE($pieceID : Integer) -> $stageID : Integer
var $piece : Object:=ds.RestorationPieces.get($pieceID)
If ($piece=Null)
	return 0
End if
var $sel : Object:=ds.TreatmentStages.query("pieceID = :1"; $pieceID)
var $maxSeq : Real:=0
If ($sel.length>0)
	$maxSeq:=$sel.max("sequence")
End if
var $st : Object:=ds.TreatmentStages.new()
var $status : Object
$st.pieceID:=$pieceID
$st.sequence:=Num($maxSeq)+1
$st.stageName:="Additional labour"
$st.stageKey:="additional"
$st.materialKey:=$piece.materialKey
$st.plannedHours:=0
$st.actualHours:=1
$st.statusKey:="done"
$st.note:="Extra bench hour recorded: 1.00 h actual, 0.00 h planned."
$st.recordedOn:=Current date
$status:=$st.save()
If ($status.success)
	$stageID:=$st.ID
	If ($piece.statusKey="intake")
		$piece.statusKey:="inProgress"
		$piece.save()
	End if
End if
