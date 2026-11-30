If (FORM Event.code=On Clicked)
	If (Form.selected=Null)
		return
	End if

	// CONFIRM returns no value - it sets the OK system variable
	// (1 = OK clicked, 0 = Cancel clicked)
	If (Form.selected.isProject)
		Confirm("このプロジェクトとその作業をすべて削除しますか？")
	Else
		Confirm("この作業を削除しますか？")
	End if
	If (OK=0)
		return
	End if

	var $t : 4D.Entity
	$t:=ds.Tasks.get(Form.selected.id)
	If ($t=Null)
		return
	End if
	If (Form.selected.isProject)
		ds.Tasks.query("sortMain = :1"; $t.sortMain).drop()
	Else
		$t.drop()
	End if
	Gantt_Refresh
End if
