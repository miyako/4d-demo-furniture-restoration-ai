//%attributes = {"invisible":true}
// Re-applies the list-box highlights after the backing collections were
// reassigned. Safe to call outside a window (the Try swallows the no-window
// case used by headless checks).
#DECLARE()
var $i : Integer
var $pos : Integer
$pos:=0
If ((Form.selectedStageID>0) & (Form.stages.length>0))
	For ($i; 1; Form.stages.length)
		If (Form.stages[$i-1].ID=Form.selectedStageID)
			$pos:=$i
		End if
	End for
End if
Try
	If ($pos>0)
		LISTBOX SELECT ROW(*; "StageList"; $pos; lk replace selection)
	End if
End try
$pos:=0
If ((Form.selectedPieceID>0) & (Form.pieces.length>0))
	For ($i; 1; Form.pieces.length)
		If (Form.pieces[$i-1].ID=Form.selectedPieceID)
			$pos:=$i
		End if
	End for
End if
Try
	If ($pos>0)
		LISTBOX SELECT ROW(*; "PieceList"; $pos; lk replace selection)
	End if
End try
