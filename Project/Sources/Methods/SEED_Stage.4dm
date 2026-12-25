//%attributes = {"invisible":true}
#DECLARE($pieceID : Integer; $sequence : Integer; $stageName : Text; $stageKey : Text; $materialKey : Text; $plannedHours : Real; $actualHours : Real; $statusKey : Text; $note : Text; $recordedOn : Date) -> $id : Integer
var $e : Object:=ds.TreatmentStages.new()
var $status : Object
$e.pieceID:=$pieceID
$e.sequence:=$sequence
$e.stageName:=$stageName
$e.stageKey:=$stageKey
$e.materialKey:=$materialKey
$e.plannedHours:=$plannedHours
$e.actualHours:=$actualHours
$e.statusKey:=$statusKey
$e.note:=$note
$e.recordedOn:=$recordedOn
$status:=$e.save()
If ($status.success)
	$id:=$e.ID
End if
