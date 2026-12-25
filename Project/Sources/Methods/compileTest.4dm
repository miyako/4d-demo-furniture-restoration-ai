//%attributes = {"invisible":true}
// Build check only: compiles for both targets and leaves the report in the
// project folder root (compile.json).
MESSAGES OFF
var $r : Object
$r:=Compile project(New object("targets"; New collection("arm64_macOS_lib"; "x86_64_generic")))
File("/PACKAGE/compile.json").setText(JSON Stringify($r))
QUIT 4D
