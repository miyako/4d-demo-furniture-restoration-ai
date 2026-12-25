//%attributes = {"invisible":true}
// USD display helper: the studio quotes in USD only.
#DECLARE($value : Real) -> $text : Text
$text:="$ "+String($value; "###,##0.00")
