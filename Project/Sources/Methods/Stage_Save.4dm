//%attributes = {"invisible":true}
// Validates and saves one stage from a plain values object (the StageEditor
// Form works as that object). $values.errorText explains a refusal.
#DECLARE($values : Object) -> $ok : Boolean
var $name : Text:=Trim(String($values.stageName))
var $material : Text:=Trim(String($values.materialLabel))
var $planned : Real:=0
var $actual : Real:=0
var $statusKey : Text:=String($values.statusKey)
var $stage : Object
var $status : Object
$values.errorText:=""
If (Length($name)=0)
	$values.errorText:="Enter a stage name before saving."
	return False
End if
If (Length($material)=0)
	$values.errorText:="Enter a material for this stage (for example Walnut)."
	return False
End if
If (VAL_IsNumber($values.plannedHours))
	$planned:=$values.plannedHours
End if
If (VAL_IsNumber($values.actualHours))
	$actual:=$values.actualHours
End if
If ($planned<0)
	$values.errorText:="Planned hours cannot be negative."
	return False
End if
If ($actual<0)
	$values.errorText:="Actual hours cannot be negative."
	return False
End if
If (($statusKey#"planned") & ($statusKey#"inProgress") & ($statusKey#"done"))
	$values.errorText:="Choose a stage status: Planned, In progress or Done."
	return False
End if
If ($values.stageID>0)
	$stage:=ds.TreatmentStages.get($values.stageID)
	If ($stage=Null)
		$values.errorText:="This stage no longer exists. Close the dialog and refresh."
		return False
	End if
Else
	$stage:=ds.TreatmentStages.new()
	$stage.pieceID:=$values.pieceID
	$stage.sequence:=$values.nextSequence
	$stage.stageKey:="plan"
End if
$stage.stageName:=$name
$stage.materialKey:=$material
$stage.plannedHours:=$planned
$stage.actualHours:=$actual
$stage.statusKey:=$statusKey
$stage.note:=String($values.note)
$stage.recordedOn:=Current date
$status:=$stage.save()
If (Not($status.success))
	$values.errorText:="The stage could not be saved. Check the values and try again."
	return False
End if
$ok:=True
