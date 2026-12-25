//%attributes = {"invisible":true}
// Display label for a stored status key. Keys stay stable in the data; only
// the label is presented.
#DECLARE($statusKey : Text) -> $label : Text
Case of 
	: ($statusKey="planned")
		$label:="Planned"
	: ($statusKey="inProgress")
		$label:="In progress"
	: ($statusKey="done")
		$label:="Done"
	: ($statusKey="intake")
		$label:="Intake"
	: ($statusKey="complete")
		$label:="Complete"
	Else 
		$label:=$statusKey
End case
