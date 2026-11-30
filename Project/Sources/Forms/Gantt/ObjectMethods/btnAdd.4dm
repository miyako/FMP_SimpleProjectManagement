If (FORM Event.code=On Clicked)
	var $options : Object
	$options:=New object("taskID"; -1)
	If (Form.selected#Null)
		// a row is selected: the new task belongs to that project and the
		// dialog locks the popup (TaskEdit_Init disables it on a preset)
		$options.projectName:=Form.selected.projectName
	End if
	Task_OpenEditor($options)
	Gantt_Refresh
End if
