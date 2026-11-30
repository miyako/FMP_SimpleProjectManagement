// Refreshes the Gantt list box contents, the 31 day headers and the range label.
// Called from the Gantt form method and after every window shift.

var $rows : Collection
var $d : Integer
var $hdrName; $hdrText : Text

$rows:=Gantt_BuildRows(Form.windowStart)
Form.rows:=$rows

For ($d; 1; 31)
	$hdrName:="hdrDay"+Choose($d<10; "0"+String($d); String($d))
	$hdrText:=String(Day of(Form.windowStart+$d-1))
	OBJECT SET TITLE(*; $hdrName; $hdrText)
End for

Form.rangeText:=String(Form.windowStart; "yyyy/MM/dd")+" - "+String(Form.windowStart+30; "yyyy/MM/dd")

Gantt_SyncButtons
