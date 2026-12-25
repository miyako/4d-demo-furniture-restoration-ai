//%attributes = {"invisible":true}
// Intake: validates one plain values object (the PieceEditor Form works as
// that object), creates the client when needed, the piece, its FROZEN
// original-estimate snapshot, and the first plan stage.
// On failure $values.errorText explains the problem and 0 is returned.
#DECLARE($values : Object) -> $pieceID : Integer
var $clientName : Text:=Trim(String($values.clientName))
var $title : Text:=Trim(String($values.title))
var $itemType : Text:=Trim(String($values.itemType))
var $material : Text:=Trim(String($values.materialLabel))
var $rate : Real:=0
var $planned : Real:=0
var $materials : Real:=0
var $client : Object
var $piece : Object
var $stage : Object
var $status : Object
var $sel : Object
var $prefix : Text
var $code : Text
var $maxN : Integer:=0
var $n : Integer
var $p : Object
$values.errorText:=""
If (Length($clientName)=0)
	$values.errorText:="Enter the client's name."
	return 0
End if
If (Length($title)=0)
	$values.errorText:="Enter a short title for the piece."
	return 0
End if
If (Length($material)=0)
	$values.errorText:="Enter the primary material (for example Walnut)."
	return 0
End if
If (VAL_IsNumber($values.hourlyRate))
	$rate:=$values.hourlyRate
End if
If (VAL_IsNumber($values.plannedHours))
	$planned:=$values.plannedHours
End if
If (VAL_IsNumber($values.estimateMaterials))
	$materials:=$values.estimateMaterials
End if
If ($rate<=0)
	$values.errorText:="Hourly rate must be greater than zero."
	return 0
End if
If ($planned<0)
	$values.errorText:="Planned hours cannot be negative."
	return 0
End if
If ($materials<0)
	$values.errorText:="Materials budget cannot be negative."
	return 0
End if

START TRANSACTION

// Client: reuse a client with the same display name, otherwise create one.
$sel:=ds.StudioClients.query("fullName = :1"; $clientName)
If ($sel.length>0)
	$client:=$sel.first()
Else
	$client:=ds.StudioClients.new()
	$client.fullName:=$clientName
	$status:=$client.save()
	If (Not($status.success))
		CANCEL TRANSACTION
		$values.errorText:="The client could not be saved."
		return 0
	End if
End if

// Intake reference: FR-<year>-<sequence>
$prefix:="FR-"+String(Year of(Current date))+"-"
$sel:=ds.RestorationPieces.query("pieceCode = :1"; $prefix+"@")
For each ($p; $sel)
	$n:=Num(Substring($p.pieceCode; Length($prefix)+1))
	If ($n>$maxN)
		$maxN:=$n
	End if
End for each
$code:=$prefix+String($maxN+1; "000")

// Piece + the frozen original-estimate snapshot
$piece:=ds.RestorationPieces.new()
$piece.clientID:=$client.ID
$piece.pieceCode:=$code
$piece.title:=$title
$piece.itemType:=$itemType
$piece.materialKey:=$material
$piece.conditionNote:=String($values.conditionNote)
$piece.outcomeNote:=""
$piece.receivedOn:=Current date
$piece.statusKey:="inProgress"
$piece.hourlyRate:=$rate
$piece.estimateHours:=$planned
$piece.estimateRate:=$rate
$piece.estimateMaterials:=$materials
$piece.estimateTotal:=($planned*$rate)+$materials
$piece.estimateSavedOn:=Current date
$piece.materialActual:=$materials
$status:=$piece.save()
If (Not($status.success))
	CANCEL TRANSACTION
	$values.errorText:="The piece could not be saved."
	return 0
End if

// First plan stage carries the planned hours in the strip. Actual hours start
// equal to the plan (the baseline the studio works from) and are revised as
// work proceeds — so recording an extra hour moves the actual, not the quote.
$stage:=ds.TreatmentStages.new()
$stage.pieceID:=$piece.ID
$stage.sequence:=1
$stage.stageName:="Assessment & treatment plan"
$stage.stageKey:="assessment"
$stage.materialKey:=$material
$stage.plannedHours:=$planned
$stage.actualHours:=$planned
$stage.statusKey:="planned"
$stage.note:="Plan created at intake."
$stage.recordedOn:=Current date
$status:=$stage.save()
If (Not($status.success))
	CANCEL TRANSACTION
	$values.errorText:="The plan stage could not be saved."
	return 0
End if
VALIDATE TRANSACTION
$pieceID:=$piece.ID
