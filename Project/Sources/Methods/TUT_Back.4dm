//%attributes = {"invisible":true}
#DECLARE()
If (Form.step>1)
	Form.step:=Form.step-1
	Meta_Set("tutorialStep"; String(Form.step))
	TUT_Render()
End if
