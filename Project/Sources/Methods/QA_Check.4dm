//%attributes = {"invisible":true}
// Appends one pass/fail record to the QA checks collection.
#DECLARE($checks : Collection; $name : Text; $expected : Variant; $actual : Variant)
var $pass : Boolean:=False
If (Value type($expected)=Is text)
	$pass:=(String($actual)=$expected)
Else
	$pass:=($actual=$expected)
End if
$checks.push(New object("check"; $name; "expected"; $expected; "actual"; $actual; "pass"; $pass))
