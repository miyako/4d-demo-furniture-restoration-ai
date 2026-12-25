//%attributes = {"invisible":true}
// Planned-versus-actual arithmetic for one piece (pure read; never rewrites the
// frozen original estimate).
//   Original estimate  = estimateHours * estimateRate + estimateMaterials
//   Current plan       = sum(stage.plannedHours) * hourlyRate + estimateMaterials
//   Actual to date     = sum(stage.actualHours)  * hourlyRate + materialActual
#DECLARE($piece : Object) -> $sum : Object
var $stageSel : Object
var $actualHours : Real:=0
var $currentPlanned : Real:=0
$stageSel:=ds.TreatmentStages.query("pieceID = :1"; $piece.ID)
If ($stageSel.length>0)
	$actualHours:=$stageSel.sum("actualHours")
	$currentPlanned:=$stageSel.sum("plannedHours")
End if
$sum:=New object
$sum.estimateHours:=$piece.estimateHours
$sum.estimateRate:=$piece.estimateRate
$sum.estimateLabour:=$piece.estimateHours*$piece.estimateRate
$sum.estimateMaterials:=$piece.estimateMaterials
$sum.estimateTotal:=$piece.estimateTotal
$sum.actualHours:=$actualHours
$sum.hourlyRate:=$piece.hourlyRate
$sum.actualLabour:=$actualHours*$piece.hourlyRate
$sum.actualMaterials:=$piece.materialActual
$sum.actualTotal:=$sum.actualLabour+$sum.actualMaterials
$sum.currentPlannedHours:=$currentPlanned
$sum.currentPlanTotal:=$currentPlanned*$piece.hourlyRate+$piece.estimateMaterials
$sum.variance:=$sum.actualTotal-$piece.estimateTotal
If ($piece.estimateTotal#0)
	$sum.variancePct:=$sum.variance/$piece.estimateTotal*100
Else
	$sum.variancePct:=0
End if
