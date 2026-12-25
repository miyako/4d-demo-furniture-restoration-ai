//%attributes = {"invisible":true}
#DECLARE($fullName : Text; $email : Text; $phone : Text) -> $id : Integer
var $e : Object:=ds.StudioClients.new()
var $status : Object
$e.fullName:=$fullName
$e.email:=$email
$e.phone:=$phone
$status:=$e.save()
If ($status.success)
	$id:=$e.ID
End if
