//%attributes = {"invisible":true}
// StudioMeta value reader (technical key/value store only).
#DECLARE($metaKey : Text) -> $value : Text
var $sel : Object
$sel:=ds.StudioMeta.query("metaKey = :1"; $metaKey)
If ($sel.length>0)
	$value:=$sel.first().metaValue
Else
	$value:=""
End if
