//%attributes = {"invisible":true}
// Edit: descriptive fields and actual materials only. The frozen estimate
// (estimateHours/Rate/Materials/Total/SavedOn) is never written here.
#DECLARE($values : Object) -> $ok : Boolean
var $title : Text:=Trim(String($values.title))
var $itemType : Text:=Trim(String($values.itemType))
var $material : Text:=Trim(String($values.materialLabel))
var $materialActual : Real:=0
var $piece : Object
var $status : Object
$values.errorText:=""
If (Length($title)=0)
	$values.errorText:="Enter a short title for the piece."
	return False
End if
If (Length($material)=0)
	$values.errorText:="Enter the primary material (for example Walnut)."
	return False
End if
$piece:=ds.RestorationPieces.get($values.pieceID)
If ($piece=Null)
	$values.errorText:="This piece no longer exists."
	return False
End if
If (VAL_IsNumber($values.materialActual))
	$materialActual:=$values.materialActual
End if
If ($materialActual<0)
	$values.errorText:="Actual materials cannot be negative."
	return False
End if
$piece.title:=$title
$piece.itemType:=$itemType
$piece.materialKey:=$material
$piece.conditionNote:=String($values.conditionNote)
$piece.outcomeNote:=String($values.outcomeNote)
$piece.materialActual:=$materialActual
$status:=$piece.save()
If (Not($status.success))
	$values.errorText:="The piece could not be saved."
	return False
End if
$ok:=True
