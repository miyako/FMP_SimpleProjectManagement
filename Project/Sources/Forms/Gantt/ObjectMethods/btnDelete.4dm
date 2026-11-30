If (FORM Event.code=On Clicked)
	If (Form.selected=Null)
		return
	End if

	var $confirm : Boolean
	If (Form.selected.isProject)
		$confirm:=Confirm("このプロジェクトとその作業をすべて削除しますか？")
	Else
		$confirm:=Confirm("この作業を削除しますか？")
	End if
	If (Not($confirm))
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
