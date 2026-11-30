// Opens the main Gantt window (non-blocking startup pattern - see the 4dstartup skill).
#DECLARE($params : Object)

var $title : Text
var $window; $left; $top; $right; $bottom : Integer

If (Count parameters=0)
	// always hop to the application process first
	CALL WORKER(1; Current method name; {})
	return
End if

SeedSampleData

$title:="簡易プロジェクト管理"
ARRAY LONGINT($windows; 0)
WINDOW LIST($windows)
var $i : Integer
For ($i; 1; Size of array($windows))
	$window:=$windows{$i}
	If (Window process($window)=Current process) && (Get window title($window)=$title)
		GET WINDOW RECT($left; $top; $right; $bottom; $window)
		SET WINDOW RECT($left; $top; $right; $bottom; $window)
		return
	End if
End for

SET MENU BAR(1)
$window:=Open form window("Gantt"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $window)
DIALOG("Gantt"; $params; *)
