//%attributes = {"invisible":true}
// Deterministic synthetic seed (seed version 1). Runs once, inside a
// transaction: every insert must succeed or the whole seed is rolled back and
// the seed marker is never written, so the next launch retries cleanly.
#DECLARE() -> $ok : Boolean
var $today : Date:=Current date
var $c1 : Integer
var $c2 : Integer
var $c3 : Integer
var $c4 : Integer
var $p1 : Integer
var $p2 : Integer
var $p3 : Integer
var $p4 : Integer
var $s : Integer
$ok:=True
START TRANSACTION

// Clients
$c1:=SEED_Client("Marguerite Okafor"; "marguerite.okafor@example.com"; "+1 555 0142")
$c2:=SEED_Client("Idris Bello"; "idris.bello@example.com"; "+1 555 0188")
$c3:=SEED_Client("Helene Laurent"; "helene.laurent@example.com"; "+1 555 0163")
$c4:=SEED_Client("Tomas Ferreira"; "tomas.ferreira@example.com"; "+1 555 0129")
If (($c1=0) | ($c2=0) | ($c3=0) | ($c4=0))
	$ok:=False
End if

// Pieces (the frozen estimate is written once, at intake)
If ($ok)
	$p1:=SEED_Piece($c1; "FR-2026-001"; "Willow side table"; "Side table"; "Walnut"; Add to date($today; 0; 0; -18); "inProgress"; 50; 2; 30; "Loose front leg, water rings on the top and dull grain. Needs joints tightened before re-oiling."; ""; 30)
End if
If ($ok)
	$p2:=SEED_Piece($c2; "FR-2026-002"; "Rosewood writing desk"; "Writing desk"; "Rosewood"; Add to date($today; 0; 0; -12); "inProgress"; 65; 8.5; 120; "Veneer lifting along the front edge and old wax polish."; ""; 120)
End if
If ($ok)
	$p3:=SEED_Piece($c3; "FR-2026-003"; "Oak spindle-back chair"; "Dining chair"; "Oak"; Add to date($today; 0; 0; -30); "complete"; 55; 6; 45; "Two spindles loose, split cane seat, dry finish."; "Joints re-glued, seat re-caned in natural cane, waxed and buffed."; 45)
End if
If ($ok)
	$p4:=SEED_Piece($c4; "FR-2026-004"; "Mahogany sewing box"; "Sewing box"; "Mahogany"; Add to date($today; 0; 0; -5); "intake"; 60; 1.5; 35; "Lid hinge loose, brass escutcheon missing, interior lining faded."; ""; 35)
End if
If (($p1=0) | ($p2=0) | ($p3=0) | ($p4=0))
	$ok:=False
End if

// Treatment stages — chronological strip per piece (planned vs actual hours)
If ($ok)
	$s:=SEED_Stage($p1; 1; "Assessment & treatment plan"; "assessment"; "Walnut"; 1; 1; "done"; "Loose front leg and water rings recorded."; Add to date($today; 0; 0; -18))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p1; 2; "Surface cleaning"; "clean"; "Walnut"; 0.5; 0.6; "done"; "Alcohol-and-water lift cleared the milk ring."; Add to date($today; 0; 0; -11))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p1; 3; "Leg repair — hide glue"; "repair"; "Walnut"; 0.5; 0.7; "inProgress"; "Joint is drying overnight."; Add to date($today; 0; 0; -3))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p2; 1; "Assessment & treatment plan"; "assessment"; "Rosewood"; 1.5; 1.5; "done"; "Front veneer edge photographed and mapped."; Add to date($today; 0; 0; -12))
	If ($s=0)
		$ok:=False
	End if
End If
If ($ok)
	$s:=SEED_Stage($p2; 2; "Veneer re-lay"; "veneer"; "Rosewood"; 4; 3; "inProgress"; "Hide glue under weights; left edge still open."; Add to date($today; 0; 0; -4))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p2; 3; "French polish"; "finish"; "Rosewood"; 3; 0; "planned"; "Shellac bodying and spiriting off."; $today)
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p3; 1; "Assessment & treatment plan"; "assessment"; "Oak"; 1; 1; "done"; "Four spindles found loose."; Add to date($today; 0; 0; -30))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p3; 2; "Joint re-gluing"; "repair"; "Oak"; 2; 2.2; "done"; "Re-glued spindles and rail joints."; Add to date($today; 0; 0; -21))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p3; 3; "Woven seat re-caning"; "repair"; "Oak"; 3; 3.4; "done"; "Natural cane woven in a six-step pattern."; Add to date($today; 0; 0; -8))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p4; 1; "Assessment & treatment plan"; "assessment"; "Mahogany"; 0.5; 0.5; "done"; "Missing brass escutcheon identified."; Add to date($today; 0; 0; -5))
	If ($s=0)
		$ok:=False
	End if
End if
If ($ok)
	$s:=SEED_Stage($p4; 2; "Brass escutcheon replacement"; "repair"; "Brass"; 1; 0; "planned"; "Pattern cast ordered from the local foundry."; $today)
	If ($s=0)
		$ok:=False
	End if
End if

If ($ok)
	$ok:=Meta_Set("seedVersion"; "1")
End if
If ($ok)
	VALIDATE TRANSACTION
Else
	CANCEL TRANSACTION
End if
