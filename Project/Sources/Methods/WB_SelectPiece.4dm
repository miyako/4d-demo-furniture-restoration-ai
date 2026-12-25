//%attributes = {"invisible":true}
// Picks a piece for the workbench: rebuilds its strip, ledger and scene.
#DECLARE($pieceID : Integer)
Form.selectedPieceID:=$pieceID
Form.selectedStageID:=0
WB_Refresh()
