//%attributes = {"invisible":true}
// Repaints the tutorial dialog text for Form.step.
#DECLARE()
Form.heading:="Guided tour · step "+String(Form.step)+" of "+String(Form.total)
Form.stepText:=TUT_StepText(Form.step)
