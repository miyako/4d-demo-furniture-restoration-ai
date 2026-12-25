//%attributes = {"invisible":true}
// Rebuilds every Workbench display field from persisted rows. Called by the
// form On Load, by selection changes and after any mutation.
#DECLARE()
var $piece : Object
var $stageSel : Object
var $rows : Collection
var $sum : Object
var $pal : Object
var $keys : Collection
var $row : Object
var $done : Integer:=0
var $progress : Integer:=0
var $planned : Integer:=0
var $sign : Text:=""
var $k : Text
var $st : Object

If (Form.selectedPieceID=0)
	$piece:=Null
Else
	$piece:=ds.RestorationPieces.get(Form.selectedPieceID)
End if

If ($piece=Null)
	Form.selectedPieceID:=0
	Form.selectedStageID:=0
	Form.pieceTitle:="No piece selected"
	Form.pieceSubline:="Use New intake to create the first piece, or pick one from the list."
	Form.stages:=New collection()
	Form.estimateTotal:=0
	Form.actualTotal:=0
	Form.ledgerMax:=1
	Form.estimateBarPct:=0
	Form.actualBarPct:=0
	Form.estLine1:=""
	Form.estLine2:=""
	Form.estLine3:=""
	Form.estimateTotalText:="$ 0.00"
	Form.estSavedText:=""
	Form.actualLine1:=""
	Form.actualLine2:=""
	Form.actualLine3:=""
	Form.actualTotalText:="$ 0.00"
	Form.currentPlanText:=""
	Form.varianceText:=""
	Form.historyText:=""
	Form.paletteName:="—"
	Form.paletteNote:=""
	WB_Scene()
Else
	Form.pieceTitle:=$piece.title+"  ·  "+$piece.pieceCode
	Form.pieceSubline:=$piece.client.fullName+"    ·    "+$piece.itemType+"    ·    received "+String($piece.receivedOn)+"    ·    "+WB_StatusLabel($piece.statusKey)

	// Chronological treatment strip rows.
	$rows:=New collection()
	$stageSel:=ds.TreatmentStages.query("pieceID = :1"; $piece.ID).orderBy("sequence ASC")
	For each ($st; $stageSel)
		$row:=New object
		$row.ID:=$st.ID
		$row.seqText:=String($st.sequence)
		$row.stageName:=$st.stageName
		$row.materialLabel:=$st.materialKey
		$row.plannedText:=WB_HoursText($st.plannedHours)
		$row.actualText:=WB_HoursText($st.actualHours)
		$row.statusLabel:=WB_StatusLabel($st.statusKey)
		$row.statusKey:=$st.statusKey
		$row.recordedText:=String($st.recordedOn)
		$row.note:=$st.note
		$rows.push($row)
		Case of 
			: ($st.statusKey="done")
				$done:=$done+1
			: ($st.statusKey="inProgress")
				$progress:=$progress+1
			Else 
				$planned:=$planned+1
		End case
	End for each
	Form.stages:=$rows

	$sum:=Cost_Summary($piece)
	Form.estimateTotal:=$sum.estimateTotal
	Form.actualTotal:=$sum.actualTotal
	Form.ledgerMax:=$sum.estimateTotal
	If ($sum.actualTotal>Form.ledgerMax)
		Form.ledgerMax:=$sum.actualTotal
	End if
	If (Form.ledgerMax<1)
		Form.ledgerMax:=1
	End if
	Form.estimateBarPct:=Round($sum.estimateTotal/Form.ledgerMax*100; 1)
	Form.actualBarPct:=Round($sum.actualTotal/Form.ledgerMax*100; 1)
	Form.estLine1:="Labour   "+WB_HoursText($sum.estimateHours)+" × "+WB_Money($sum.estimateRate)+" / h"
	Form.estLine2:="= "+WB_Money($sum.estimateLabour)
	Form.estLine3:="Materials   "+WB_Money($sum.estimateMaterials)
	Form.estimateTotalText:=WB_Money($sum.estimateTotal)
	Form.estSavedText:="Frozen at intake · "+String($piece.estimateSavedOn)
	Form.actualLine1:="Labour   "+WB_HoursText($sum.actualHours)+" × "+WB_Money($sum.hourlyRate)+" / h"
	Form.actualLine2:="= "+WB_Money($sum.actualLabour)
	Form.actualLine3:="Materials   "+WB_Money($sum.actualMaterials)
	Form.actualTotalText:=WB_Money($sum.actualTotal)
	Form.currentPlanText:="Current plan  "+WB_HoursText($sum.currentPlannedHours)+"  →  "+WB_Money($sum.currentPlanTotal)

	If ($sum.variance>=0)
		$sign:="+"
	End if
	Form.varianceText:="Actual vs original estimate   "+$sign+WB_Money($sum.variance)+"   ("+$sign+String($sum.variancePct; "0.0")+"%)"
	Form.historyText:="Treatment log · "+String($stageSel.length)+" stages · "+String($done)+" done · "+String($progress)+" in progress · "+String($planned)+" planned"

	// Material palette
	$pal:=WB_Palette($piece.materialKey)
	Form.paletteName:=$pal.name
	Form.paletteNote:=$pal.note
	$keys:=New collection("Walnut"; "Oak"; "Rosewood"; "Mahogany"; "Cherry"; "Ash"; "Brass"; "Linen")
	Try
		For each ($k; $keys)
			OBJECT SET VISIBLE(*; "Swatch"+$k; ($k=$pal.name))
		End for each
	End try
	WB_Scene()
End if
WB_Highlight()
