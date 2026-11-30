// Headless test of the TaskEdit init/save logic. Run with:
//   tool4d --skip-onstartup --startup-method=test_editor --data=<copy of Data>
// Uses FORM LOAD so the Form object exists without a window (no DIALOG under tool4d).
#DECLARE($params : Object)

var $form : Object
var $t : 4D.Entity
var $maxMain; $maxSub : Integer

SeedSampleData

// --- edit mode: load task 2 (企画検討 of project 1) ---
$form:=New object()
$form.taskID:=2
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
ASSERT($form.isNew=False; "edit mode detected")
ASSERT($form.entity.taskName="企画検討"; "entity loaded")
ASSERT($form.dropColor.index=1; "color dropdown positioned on グリーン")
ASSERT($form.dropProject.index=0; "project dropdown positioned on own project")
ASSERT(Not(OBJECT Get enabled(*; "dropProject")); "edit mode locks the project popup")
ASSERT($form.taskName="企画検討"; "task name bound")
ASSERT($form.dateStart=!2024-01-10!; "start date bound")
FORM UNLOAD

// --- edit mode: save a change ---
$form:=New object()
$form.taskID:=2
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
$form.notes:="テスト備考"
$form.dateEnd:=!2024-02-29!
ASSERT(TaskEdit_Save; "save succeeds")
FORM UNLOAD
$t:=ds.Tasks.get(2)
ASSERT($t.notes="テスト備考"; "notes persisted")
ASSERT($t.dateEnd=!2024-02-29!; "end date persisted")

// --- validation: missing color rejects ---
$form:=New object()
$form.taskID:=2
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
$form.dropColor.index:=-1
ASSERT(TaskEdit_Save=False; "missing color rejected")
FORM UNLOAD

// --- validation: start after end rejects ---
$form:=New object()
$form.taskID:=2
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
$form.dateStart:=!2024-03-01!
$form.dateEnd:=!2024-02-01!
ASSERT(TaskEdit_Save=False; "start after end rejected")
FORM UNLOAD

// --- new task in an existing project ---
$maxSub:=ds.Tasks.query("sortMain = :1"; 1).max("sortSub")
$form:=New object()  // no taskID -> new task
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
ASSERT($form.isNew; "new mode detected")
$form.taskName:="テスト作業"
$form.dropProject.index:=0  // first existing project
$form.dropColor.index:=2
$form.dateStart:=!2024-06-01!
$form.dateEnd:=!2024-06-30!
ASSERT(TaskEdit_Save; "new task saves")
FORM UNLOAD
ASSERT(ds.Tasks.all().length=36; "one record added")
$t:=ds.Tasks.query("sortMain = 1 AND taskName = :1"; "テスト作業").first()
ASSERT($t#Null; "new task in project 1")
var $v1; $v2 : Integer
$v1:=$t.sortSub
$v2:=$maxSub
ASSERT($t.sortSub=($maxSub+1); "new task sorted last in its project")
ASSERT($t.color.id=3; "color 3 linked")

// --- new task as a new project ---
$form:=New object()
FORM LOAD("TaskEdit"; $form)
TaskEdit_Init
$form.taskName:=""
$form.dropProject.index:=($form.dropProject.values.length-1)
$form.projectNameNew:="テスト新規プロジェクト"
$form.assignee:="佐藤"
$form.dropColor.index:=3
$form.dateStart:=!2025-01-01!
$form.dateEnd:=!2025-01-31!
ASSERT(TaskEdit_Save; "new project saves")
FORM UNLOAD
ASSERT(ds.Tasks.all().length=37; "header only added for empty task name")
$maxMain:=ds.Tasks.all().max("sortMain")
$t:=ds.Tasks.query("sortMain = :1 AND sortSub = 1"; $maxMain).first()
ASSERT($t#Null; "new project header exists")
ASSERT($t.projectName="テスト新規プロジェクト"; "project name saved")
ASSERT($t.assignee="佐藤"; "assignee saved on header")
ASSERT(ds.Tasks.query("sortMain = :1 AND sortSub > 1"; $maxMain).length=0; "empty task name creates header only")

// presets from a selected row or a double click on an empty Gantt cell:
// project pre-selected and locked, dates start on the clicked day
FORM LOAD("TaskEdit"; $form)
$form.taskID:=-1
$form.preset:=New object("projectName"; "2024○○○○ゼリー "; "dateStart"; !2024-03-01!)
TaskEdit_Init
ASSERT($form.dropProject.index=0; "preset selects the row's project in the dropdown")
ASSERT(Not(OBJECT Get enabled(*; "dropProject")); "preset locks the project popup")
ASSERT($form.dateStart=!2024-03-01!; "preset sets the start date")
ASSERT($form.dateEnd=!2024-03-01!; "preset sets the end date")
FORM UNLOAD

// no preset (追加 with no selection): the popup stays enabled for choosing
$form:=New object()  // must not inherit the preset from the block above
FORM LOAD("TaskEdit"; $form)
$form.taskID:=-1
TaskEdit_Init
ASSERT(OBJECT Get enabled(*; "dropProject"); "no preset leaves the project popup enabled")
FORM UNLOAD

LOG EVENT(Into system standard outputs; "PASS test_editor")
QUIT 4D
