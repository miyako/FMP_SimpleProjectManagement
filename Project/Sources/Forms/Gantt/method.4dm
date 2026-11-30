Case of
	: (FORM Event.code=On Load)
		If (Undefined(Form.windowStart))
			Form.windowStart:=Gantt_DefaultWindowStart
		End if
		Form.selected:=Null
		Gantt_Refresh
	: (FORM Event.code=On Selection Change)
		Gantt_SyncButtons
	: (FORM Event.code=On Double Clicked)
		Gantt_DoubleClick
End case
