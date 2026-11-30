// Opens the modal TaskEdit dialog. Pass no task id to add a new record.
#DECLARE($taskID : Integer) -> $accepted : Boolean

var $params : Object
var $window : Integer

$params:=New object()
$params.taskID:=$taskID

$window:=Open form window("TaskEdit"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("TaskEdit"; $params)
$accepted:=(OK=1)
CLOSE WINDOW($window)
