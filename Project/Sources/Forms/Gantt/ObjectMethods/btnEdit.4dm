If (FORM Event.code=On Clicked)
	If (Form.selected#Null)
		If (Not(Bool(Form.selected.isProject)))
			Task_OpenEditor(New object("taskID"; Form.selected.id))
			Gantt_Refresh
		End if
	End if
End if
