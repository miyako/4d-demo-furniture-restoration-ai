//%attributes = {"invisible":true}
// StudioMeta value writer. Creates the key on first use, updates afterwards.
#DECLARE($metaKey : Text; $value : Text) -> $ok : Boolean
var $sel : Object
var $e : Object
var $status : Object
$sel:=ds.StudioMeta.query("metaKey = :1"; $metaKey)
If ($sel.length>0)
	$e:=$sel.first()
Else
	$e:=ds.StudioMeta.new()
	$e.metaKey:=$metaKey
End if
$e.metaValue:=$value
$status:=$e.save()
$ok:=$status.success
