//%attributes = {"invisible":true}
// Desktop entry point. Seeds a clean database once, then opens the one
// operational window (Workbench). QUIT 4D runs when the window closes.
var $window : Integer
var $seedOK : Boolean
$seedOK:=SEED_Ensure()
If (Not($seedOK))
	// A non-empty store without a seed marker is never overwritten. Tell the
	// operator and let them review the data file.
	ALERT("The studio data could not be prepared on startup. Existing records were left untouched.")
End if
$window:=Open form window("Workbench"; Plain form window)
SET WINDOW RECT(40; 50; 1480; 930)
DIALOG("Workbench"; New object())
QUIT 4D
