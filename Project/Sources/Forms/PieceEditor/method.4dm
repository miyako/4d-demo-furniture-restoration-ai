// PieceEditor form method. Intake shows the estimate fields; Edit shows the
// outcome note and the actual materials spent. The frozen estimate is never
// editable after intake.
Case of 
	: (FORM Event.code=On Load)
		If (Form.mode="edit")
			OBJECT SET VISIBLE(*; "PlannedHours"; False)
			OBJECT SET VISIBLE(*; "HourlyRate"; False)
			OBJECT SET VISIBLE(*; "EstimateMaterials"; False)
			OBJECT SET VISIBLE(*; "LblPlannedHours"; False)
			OBJECT SET VISIBLE(*; "LblHourlyRate"; False)
			OBJECT SET VISIBLE(*; "LblEstimateMaterials"; False)
			OBJECT SET VISIBLE(*; "PlanIntro"; False)
			OBJECT SET VISIBLE(*; "ClientName"; False)
			OBJECT SET VISIBLE(*; "LblClientName"; False)
			OBJECT SET VISIBLE(*; "LockNote"; True)
		Else
			OBJECT SET VISIBLE(*; "MaterialActual"; False)
			OBJECT SET VISIBLE(*; "OutcomeNote"; False)
			OBJECT SET VISIBLE(*; "LblMaterialActual"; False)
			OBJECT SET VISIBLE(*; "LblOutcomeNote"; False)
			OBJECT SET VISIBLE(*; "LockNote"; False)
		End if
End case
