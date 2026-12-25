//%attributes = {"invisible":true}
// Workbench form On Load: build the pieces list and select the first piece.
#DECLARE()
var $rows : Collection:=New collection()
var $sel : Object
var $firstID : Integer:=0
var $p : Object
Form.showingAfter:=False
Form.selectedStageID:=0
Form.selectedPieceID:=0
$sel:=ds.RestorationPieces.all().orderBy("pieceCode ASC")
For each ($p; $sel)
	$rows.push(New object("ID"; $p.ID; "pieceCode"; $p.pieceCode; "title"; $p.title))
	If ($firstID=0)
		$firstID:=$p.ID
	End if
End for each
Form.pieces:=$rows
WB_SelectPiece($firstID)
