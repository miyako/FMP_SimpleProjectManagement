// Initializes the TaskEdit dialog. Form.taskID: -1 (or missing) = new record.
// Implements the "linked registration" feature of the original app: a new task
// is attached to an existing project, or creates a new project header row.

var $t : 4D.Entity
var $e : 4D.Entity
var $projects : 4D.EntitySelection
var $values : Collection
var $idx : Integer

var $taskID : Integer
$taskID:=-1
If (Not(Undefined(Form.taskID)))
	$taskID:=Form.taskID
End if
Form.isNew:=($taskID=-1)
Form.isProjectRow:=False
Form.entity:=Null

// project dropdown: existing project names + "new project" entry
$values:=New collection()
$projects:=ds.Tasks.query("sortSub = :1"; 1).orderBy("sortMain asc")
For each ($e; $projects)
	$values.push($e.projectName)
End for each
$values.push("（新規プロジェクト）")
Form.projects:=$projects
Form.dropProject:=New object()
Form.dropProject.values:=$values
Form.dropProject.index:=-1
Form.dropProject.currentValue:="プロジェクトを選択"

// color dropdown
$values:=New collection()
Form.colors:=ds.Colors.all().orderBy("id asc")
For each ($e; Form.colors)
	$values.push($e.name)
End for each
Form.dropColor:=New object()
Form.dropColor.values:=$values
Form.dropColor.index:=-1
Form.dropColor.currentValue:="カラーを選択"

Form.taskName:=""
Form.notes:=""
Form.assignee:=""
Form.projectNameNew:=""
Form.dateStart:=Current date
Form.dateEnd:=Current date

If (Form.isNew)
	OBJECT SET VISIBLE(*; "inpNewProject"; False)
	OBJECT SET VISIBLE(*; "inpAssignee"; False)
	// enabled unless a preset locks it (the state persists across FORM LOAD
	// instances of the same form, so never rely on the default)
	OBJECT SET ENABLED(*; "dropProject"; True)
	If (Not(Undefined(Form.preset)))
		// presets from a selected row or a double click on a Gantt cell:
		// pre-select the row's project, start the task on the clicked day,
		// and lock the popup (the target project is already decided)
		If (Not(Undefined(Form.preset.projectName)))
			$idx:=Form.dropProject.values.indexOf(Form.preset.projectName)
			If ($idx>=0)
				Form.dropProject.index:=$idx
			End if
			OBJECT SET ENABLED(*; "dropProject"; False)
		End if
		If (Not(Undefined(Form.preset.dateStart)))
			Form.dateStart:=Form.preset.dateStart
			Form.dateEnd:=Form.preset.dateStart
		End if
	End if
Else
	$t:=ds.Tasks.get(Form.taskID)
	If ($t=Null)
		return
	End if
	Form.entity:=$t
	Form.dateStart:=$t.dateStart
	Form.dateEnd:=$t.dateEnd
	Form.taskName:=$t.taskName
	Form.notes:=$t.notes
	Form.assignee:=$t.assignee
	If ($t.color#Null)
		$idx:=Form.dropColor.values.indexOf($t.color.name)
		If ($idx>=0)
			Form.dropColor.index:=$idx
		End if
	End if
	If ($t.sortSub=1)
		// editing a project header row: edit the project name and assignee directly
		Form.isProjectRow:=True
		Form.projectNameNew:=$t.projectName
		OBJECT SET VISIBLE(*; "dropProject"; False)
		OBJECT SET VISIBLE(*; "inpNewProject"; True)
		OBJECT SET VISIBLE(*; "inpAssignee"; True)
		OBJECT SET VISIBLE(*; "inpTask"; False)
		OBJECT SET VISIBLE(*; "lblTask"; False)
	Else
		// editing a task row: select its project in the dropdown
		OBJECT SET VISIBLE(*; "inpNewProject"; False)
		OBJECT SET VISIBLE(*; "inpAssignee"; False)
		var $header : 4D.Entity
		$header:=ds.Tasks.query("sortMain = :1 && sortSub = :2"; $t.sortMain; 1).first()
		If ($header#Null)
			$idx:=Form.dropProject.values.indexOf($header.projectName)
			If ($idx>=0)
				Form.dropProject.index:=$idx
			End if
		End if
		// editing an existing task: the project is fixed (moving a task
		// between projects is not part of the original app)
		OBJECT SET ENABLED(*; "dropProject"; False)
	End if
End if
