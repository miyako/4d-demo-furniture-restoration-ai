//%attributes = {"invisible":true}
#DECLARE($clientID : Integer; $pieceCode : Text; $title : Text; $itemType : Text; $materialKey : Text; $receivedOn : Date; $statusKey : Text; $hourlyRate : Real; $estimateHours : Real; $estimateMaterials : Real; $conditionNote : Text; $outcomeNote : Text; $materialActual : Real) -> $id : Integer
var $e : Object:=ds.RestorationPieces.new()
var $status : Object
$e.clientID:=$clientID
$e.pieceCode:=$pieceCode
$e.title:=$title
$e.itemType:=$itemType
$e.materialKey:=$materialKey
$e.receivedOn:=$receivedOn
$e.statusKey:=$statusKey
$e.hourlyRate:=$hourlyRate
$e.estimateHours:=$estimateHours
$e.estimateRate:=$hourlyRate
$e.estimateMaterials:=$estimateMaterials
$e.estimateTotal:=$estimateHours*$hourlyRate+$estimateMaterials
$e.estimateSavedOn:=$receivedOn
$e.materialActual:=$materialActual
$e.conditionNote:=$conditionNote
$e.outcomeNote:=$outcomeNote
$status:=$e.save()
If ($status.success)
	$id:=$e.ID
End if
