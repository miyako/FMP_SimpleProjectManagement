// Handles the list box events declared in form.4DForm:
//   onDoubleClick     -> open the task editor for the clicked cell
//   onSelectionChange -> sync the 編集/削除 buttons with the selection
Case of
	: (FORM Event.code=On Double Clicked)
		Gantt_DoubleClick
	: (FORM Event.code=On Selection Change)
		Gantt_SyncButtons
End case
