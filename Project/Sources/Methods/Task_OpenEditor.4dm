// Opens the modal TaskEdit dialog. $options.taskID = -1 (or missing) adds a
// new record; optional presets for a new record: projectName (pre-selects
// the project dropdown), dateStart (initial start and end date).
#DECLARE($options : Object) -> $accepted : Boolean

var $params : Object
var $preset : Object
var $taskID : Integer
var $window : Integer

If (Undefined($options) || ($options=Null))
	$options:=New object()
End if

$taskID:=-1
If (Not(Undefined($options.taskID)))
	$taskID:=$options.taskID
End if

$preset:=New object()
If (Not(Undefined($options.projectName)))
	$preset.projectName:=$options.projectName
End if
If (Not(Undefined($options.dateStart)))
	$preset.dateStart:=$options.dateStart
End if

$params:=New object("taskID"; $taskID; "preset"; $preset)

$window:=Open form window("TaskEdit"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("TaskEdit"; $params)
$accepted:=(OK=1)
CLOSE WINDOW($window)
