// Refreshes the Gantt list box contents, the 31 day headers and the range label.
// Called from the Gantt form method and after every window shift.
// The selected row is restored after the rebuild: assigning a new collection
// to the list box dataSource clears the selection binding, so remember the
// selected row id and re-select it (highlight needs a form window - guarded
// for windowless offscreen renders).

var $rows : Collection
var $selID : Integer
var $d : Integer
var $hdrName; $hdrText : Text

If (Form.selected#Null)
	$selID:=Form.selected.id
End if

$rows:=Gantt_BuildRows(Form.windowStart)
Form.rows:=$rows

For ($d; 1; 31)
	$hdrName:="hdrDay"+Choose($d<10; "0"+String($d); String($d))
	$hdrText:=String(Day of(Form.windowStart+$d-1))
	OBJECT SET TITLE(*; $hdrName; $hdrText)
End for

Form.rangeText:=String(Form.windowStart; "yyyy/MM/dd")+" - "+String(Form.windowStart+30; "yyyy/MM/dd")

If ($selID#0)
	var $i; $pos : Integer
	$pos:=0
	For ($i; 0; $rows.length-1)
		If ($rows[$i].id=$selID)
			$pos:=$i+1
			$i:=$rows.length  // found: leave the loop
		End if
	End for
	If ($pos>0)
		If (Current form window#0)
			LISTBOX SELECT ROW(*; "lbGantt"; $pos; lk replace selection)
		End if
		Form.selected:=$rows[$pos-1]
	Else
		// the selected row was deleted
		Form.selected:=Null
	End if
End if

Gantt_SyncButtons
