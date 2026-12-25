//%attributes = {"invisible":true}
// Startup seed gate. A fully empty database is seeded once inside a
// transaction; an existing database is never overwritten, even if partial.
#DECLARE() -> $ok : Boolean
var $meta : Text
$meta:=Meta_Get("seedVersion")
If ($meta="")
	// No seed marker: only seed when every user table is empty.
	If ((ds.StudioClients.all().length=0) & (ds.RestorationPieces.all().length=0) & (ds.TreatmentStages.all().length=0) & (ds.StudioMeta.all().length=0))
		$ok:=SEED_Populate()
	Else
		$ok:=False
	End if
Else
	$ok:=True
End if
