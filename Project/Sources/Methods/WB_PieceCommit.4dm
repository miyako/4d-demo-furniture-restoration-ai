//%attributes = {"invisible":true}
// PieceEditor Save handler (Form is the dialog object).
#DECLARE() -> $ok : Boolean
var $pieceID : Integer
If (String(Form.mode)="new")
	$pieceID:=Piece_Create(Form)
	If ($pieceID>0)
		Form.createdID:=$pieceID
		$ok:=True
	End if
Else
	$ok:=Piece_Update(Form)
	If ($ok)
		Form.createdID:=Form.pieceID
	End if
End if
