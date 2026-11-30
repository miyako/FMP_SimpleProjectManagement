// Double click on the Gantt list box.
// - a filled day cell opens the editor for the row's record (task or project
//   header), exactly like the original app's cell click
// - an empty day cell opens the add dialog with the clicked date and the
//   row's project pre-selected
// - the label column keeps the original behaviour: a project header toggles
//   its tasks, a task row opens the editor
#DECLARE

// LISTBOX GET CELL POSITION returns a column NUMBER (1-based over all
// columns): 1 = colLabel, 2 = colAssignee, 3..33 = colDay01..colDay31.
var $colNum; $rowNum; $day : Integer
var $item : Object
var $fillName : Text
var $fill : Text
var $d : Date

LISTBOX GET CELL POSITION(*; "lbGantt"; $colNum; $rowNum)
If (($rowNum<1) || ($rowNum>Form.rows.length))
	return
End if
$item:=Form.rows[$rowNum-1]
If ($item=Null)
	return
End if

$day:=$colNum-2

If ($day>0)
	$d:=Form.windowStart+$day-1
	$fillName:="fill"+Choose($day<10; "0"+String($day); String($day))
	$fill:=$item[$fillName]
	If ($fill="")
		Task_OpenEditor(New object("taskID"; -1; "projectName"; $item.projectName; "dateStart"; $d))
	Else
		Task_OpenEditor(New object("taskID"; $item.id))
	End if
	Gantt_Refresh
Else
	If (Bool($item.isProject))
		Gantt_ToggleExpand
	Else
		Task_OpenEditor(New object("taskID"; $item.id))
		Gantt_Refresh
	End if
End if
