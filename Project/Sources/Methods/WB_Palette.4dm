//%attributes = {"invisible":true}
// Material palette: an original studio palette of restoration materials. Each
// entry returns the swatch fill, label colour and a short note.
#DECLARE($materialKey : Text) -> $entry : Object
var $k : Text:=Lowercase(Trim($materialKey))
Case of 
	: ($k="walnut")
		$entry:=New object("name"; "Walnut"; "fill"; "#6B4423"; "text"; "#FFFFFF"; "note"; "Oiled walnut · warm, open grain")
	: ($k="oak")
		$entry:=New object("name"; "Oak"; "fill"; "#B98A52"; "text"; "#2B2118"; "note"; "Smoked oak · straight, honey grain")
	: ($k="rosewood")
		$entry:=New object("name"; "Rosewood"; "fill"; "#5B2A22"; "text"; "#FFFFFF"; "note"; "Rosewood veneer · deep red brown")
	: ($k="mahogany")
		$entry:=New object("name"; "Mahogany"; "fill"; "#7A2E1D"; "text"; "#FFFFFF"; "note"; "Mahogany · tight ribbon figure")
	: ($k="cherry")
		$entry:=New object("name"; "Cherry"; "fill"; "#9C4A32"; "text"; "#FFFFFF"; "note"; "Aged cherry · reddening with time")
	: ($k="ash")
		$entry:=New object("name"; "Ash"; "fill"; "#D9C39B"; "text"; "#2B2118"; "note"; "Pale ash · open ring pores")
	: ($k="brass")
		$entry:=New object("name"; "Brass"; "fill"; "#B08D3F"; "text"; "#2B2118"; "note"; "Brushed brass · warm patina")
	: ($k="linen")
		$entry:=New object("name"; "Linen"; "fill"; "#D8CDB8"; "text"; "#2B2118"; "note"; "Untreated linen · neutral ground")
	Else 
		$entry:=New object("name"; Trim($materialKey); "fill"; "#8B7D6B"; "text"; "#FFFFFF"; "note"; "Not in the studio palette")
End case
