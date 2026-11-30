Case of
	: (FORM Event.code=On Load)
		If (Undefined(Form.windowStart))
			Form.windowStart:=Gantt_DefaultWindowStart
		End if
		Form.selected:=Null
		Gantt_Refresh
	: (FORM Event.code=On Double Clicked)
		If (Form.selected=Null)
			return
		End if
		If (Bool(Form.selected.isProject))
			Gantt_ToggleExpand
		Else
			Task_OpenEditor(Form.selected.id)
			Gantt_Refresh
		End if
End case
