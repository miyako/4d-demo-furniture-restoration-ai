//%attributes = {"invisible":true}
// Tutorial copy: five steps through the real workflow using the sample data.
#DECLARE($step : Integer) -> $text : Text
Case of 
	: ($step=1)
		$text:="Welcome to the Atelier No.7 workbench.\n\nThe window has three panes. On the left is every piece in the studio. In the middle is the selected piece: its treatment strip (the stages of work in order) and the Before/After workbench. On the right is the estimate ledger: the original quote that was frozen at intake, sitting beside what the work has actually cost."
	: ($step=2)
		$text:="Pick a piece in the left rail — try the Willow side table (FR-2026-001).\n\nIts condition at intake appears in the Before/After panel together with the material palette swatch. Press the After button to flip the same panel to the outcome note."
	: ($step=3)
		$text:="Read the treatment strip in the middle. Each row is one stage in the order it happened — assessment, cleaning, repair, finishing — with its planned hours and its recorded hours.\n\nClick a stage to select it. Use Edit stage… to change its hours, Add stage to plan a new one, Mark done to stamp it complete, or Delete to remove it (with confirmation)."
	: ($step=4)
		$text:="Now quote your own piece. Press ＋ New intake on the left. Enter a client name and a title, keep Walnut, set the hourly rate to 50, the planned hours to 2 and the materials budget to 30, then press Save.\n\nThe ledger on the right shows the Original estimate: 2.00 h × USD 50.00 plus USD 30.00 materials = USD 130.00, frozen on today's date. Its Actual to date starts from that plan (2.00 h) — revise the stage's actual hours as the work really goes."
	: ($step=5)
		$text:="With the new piece selected, click Record 1 h extra. A new stage — Additional labour — is appended to the chronological strip with 1.00 h actual and 0.00 h planned. The ledger's Actual to date becomes USD 180.00 (3.00 h × USD 50.00 + USD 30.00) while the frozen Original estimate still reads USD 130.00.\n\nClose the window and open the studio again: the stage history and the comparison are still there. To replay this tour, use Studio ▸ Tutorial."
	Else 
		$text:=""
End case
