//%attributes = {"invisible":true}
// Rebuilds the left rail list (after intake or edit) and keeps the selection.
#DECLARE()
var $rows : Collection:=New collection()
var $sel : Object
var $p : Object
$sel:=ds.RestorationPieces.all().orderBy("pieceCode ASC")
For each ($p; $sel)
	$rows.push(New object("ID"; $p.ID; "pieceCode"; $p.pieceCode; "title"; $p.title))
End for each
Form.pieces:=$rows
WB_Refresh()
