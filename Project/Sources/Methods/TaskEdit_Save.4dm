// Validates and saves the TaskEdit dialog. Returns True when the dialog may close.

var $t : 4D.Entity
var $colorID : Integer
var $ok : Boolean

$ok:=True

If ((Form.dropColor.index<0) || (Form.dateStart=!00/00/00!) || (Form.dateEnd=!00/00/00!))
	ALERT("カラーと開始日・終了日を入力してください。")
	return False
End if
If (Form.dateStart>Form.dateEnd)
	ALERT("開始日が終了日より後になっています。")
	return False
End if
$colorID:=Form.colors[Form.dropColor.index].id

If (Form.isNew)
	// linked registration: attach the new task to a project (existing or new)
	If (Form.dropProject.index<0)
		ALERT("プロジェクトを選択してください。")
		return False
	End if

	var $selectedProject : Text
	var $sortMain : Integer
	$selectedProject:=Form.dropProject.values[Form.dropProject.index]

	If ($selectedProject="（新規プロジェクト）")
		If (Form.projectNameNew="")
			ALERT("新しいプロジェクト名を入力してください。")
			return False
		End if
		$sortMain:=(ds.Tasks.all().max("sortMain")+1)

		// the project header row
		$t:=ds.Tasks.new()
		$t.sortMain:=$sortMain
		$t.sortSub:=1
		$t.isExpanded:=True
		$t.projectName:=Form.projectNameNew
		$t.assignee:=Form.assignee
		$t.dateStart:=Form.dateStart
		$t.dateEnd:=Form.dateEnd
		$t.notes:=Form.notes
		$t.colorID:=$colorID
		$t.save()
	Else
		var $header : 4D.Entity
		$header:=ds.Tasks.query("sortMain = :1 && sortSub = :2"; Form.projects[Form.dropProject.index].sortMain; 1).first()
		If ($header=Null)
			ALERT("プロジェクトが見つかりません。")
			return False
		End if
		$sortMain:=$header.sortMain
	End if

	If (Form.taskName="")
		// no task name: only the project header row was requested
		return True
	End if

	$t:=ds.Tasks.new()
	$t.sortMain:=$sortMain
	$t.sortSub:=((ds.Tasks.query("sortMain = :1"; $sortMain).max("sortSub"))+1)
	$t.isExpanded:=True
	$t.projectName:=Choose($selectedProject="（新規プロジェクト）"; Form.projectNameNew; $selectedProject)
	$t.taskName:=Form.taskName
	$t.dateStart:=Form.dateStart
	$t.dateEnd:=Form.dateEnd
	$t.notes:=Form.notes
	$t.colorID:=$colorID
	$t.save()
Else
	$t:=Form.entity
	If ($t=Null)
		ALERT("レコードが見つかりません。")
		return False
	End if
	If (Form.isProjectRow)
		$t.projectName:=Form.projectNameNew
		$t.assignee:=Form.assignee
	Else
		// moving the task to another project puts it last in that project
		If (Form.dropProject.index>=0)
			var $newMain : Integer
			$newMain:=Form.projects[Form.dropProject.index].sortMain
			If ($newMain#$t.sortMain)
				$t.sortMain:=$newMain
				$t.sortSub:=((ds.Tasks.query("sortMain = :1"; $newMain).max("sortSub"))+1)
			End if
		End if
		$t.taskName:=Form.taskName
	End if
	$t.dateStart:=Form.dateStart
	$t.dateEnd:=Form.dateEnd
	$t.notes:=Form.notes
	$t.colorID:=$colorID
	$t.save()
End if

return True
