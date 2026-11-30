// Toggles the expansion of the project row currently selected in the Gantt
// list box and refreshes. Called by the Gantt form method (double click on a
// project row) and by the smoke test.
#DECLARE -> $toggled : Boolean

var $t : 4D.Entity

If (Form.selected=Null)
	return False
End if

$t:=ds.Tasks.get(Form.selected.id)
If ($t=Null)
	return False
End if

$t.isExpanded:=Not($t.isExpanded)
$t.save()
Gantt_Refresh
return True
