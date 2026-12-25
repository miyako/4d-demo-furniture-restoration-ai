//%attributes = {"invisible":true}
// Opens the guided tour. Resumes at the stored step unless a finished tour is
// replayed; progress lives in StudioMeta, never in business records.
#DECLARE($replay : Boolean)
var $step : Integer:=1
var $data : Object
var $w : Integer
If ($replay=False)
	If (Meta_Get("tutorialDone")#"1")
		$step:=Num(Meta_Get("tutorialStep"))
		If ($step<1)
			$step:=1
		End if
		If ($step>5)
			$step:=5
		End if
	End if
End if
$data:=New object("step"; $step; "total"; 5; "heading"; ""; "stepText"; "")
$data.heading:="Guided tour · step "+String($step)+" of 5"
$data.stepText:=TUT_StepText($step)
$w:=Open form window("Tutorial"; Plain form window; 620; 440)
SET WINDOW RECT(400; 200; 1020; 640)
DIALOG("Tutorial"; $data)
CLOSE WINDOW($w)
