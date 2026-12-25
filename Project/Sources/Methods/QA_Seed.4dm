//%attributes = {"invisible":true}
// test helper: seeds the sample studio into whatever data file is open.
#DECLARE()
var $ok : Boolean
$ok:=SEED_Ensure()
File("/PACKAGE/qa_seed.json").setText(JSON Stringify(New object("seeded"; $ok)))
QUIT 4D
