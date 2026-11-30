// Form-level events only; the list box events are handled by
// ObjectMethods/lbGantt.4dm.
Case of
	: (FORM Event.code=On Load)
		If (Undefined(Form.windowStart))
			Form.windowStart:=Gantt_DefaultWindowStart
		End if
		Form.selected:=Null
		Gantt_Refresh
End case
