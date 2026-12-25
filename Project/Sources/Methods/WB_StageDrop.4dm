//%attributes = {"invisible":true}
// Deletes one stage. The caller (a GUI object method) owns the confirmation.
#DECLARE($stageID : Integer) -> $ok : Boolean
var $stage : Object:=ds.TreatmentStages.get($stageID)
var $status : Object
If ($stage=Null)
	return False
End if
$status:=$stage.drop()
If ($status.success)
	$ok:=True
End if
