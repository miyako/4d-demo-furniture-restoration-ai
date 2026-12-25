//%attributes = {"invisible":true}
#DECLARE()
If (Form.step<Form.total)
	Form.step:=Form.step+1
	Meta_Set("tutorialStep"; String(Form.step))
	TUT_Render()
Else
	Meta_Set("tutorialDone"; "1")
	Meta_Set("tutorialStep"; "1")
	ACCEPT
End if
