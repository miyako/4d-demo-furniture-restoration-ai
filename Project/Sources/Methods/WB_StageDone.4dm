//%attributes = {"invisible":true}
// Marks a stage done, stamping the date. Actual hours are never invented:
// the operator records them with Edit stage.
#DECLARE($stageID : Integer) -> $ok : Boolean
var $stage : Object:=ds.TreatmentStages.get($stageID)
var $status : Object
If ($stage=Null)
	return False
End if
$stage.statusKey:="done"
$stage.recordedOn:=Current date
$status:=$stage.save()
If ($status.success)
	$ok:=True
End if
