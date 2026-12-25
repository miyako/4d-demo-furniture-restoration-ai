//%attributes = {"invisible":true}
// Value type() has no "Is number" constant: numbers are Real (or Integer /
// Longint for declared variables). This helper keeps the guards explicit.
#DECLARE($value : Variant) -> $isNumber : Boolean
$isNumber:=((Value type($value)=Is real) | (Value type($value)=Is integer) | (Value type($value)=Is longint))
