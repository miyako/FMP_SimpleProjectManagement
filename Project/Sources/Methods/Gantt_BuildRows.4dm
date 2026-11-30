// Builds the list box rows for the Gantt view.
// Replaces the FileMaker computed columns cdDay01-43 / cTarget01-43 /
// cnMin / cnMax / cnCount: in the port the 31-day grid is computed at
// display time, not stored.
#DECLARE($windowStart : Date) -> $rows : Collection

var $colorMap : Object
var $expanded : Object
var $row : Object
var $esColors : 4D.EntitySelection
var $esTasks : 4D.EntitySelection
var $e : 4D.Entity
var $t : 4D.Entity
var $day : Date
var $fill; $name : Text
var $d : Integer
var $covered; $isProject; $weekend : Boolean

$rows:=New collection()

$colorMap:=New object()
$esColors:=ds.Colors.all()
For each ($e; $esColors)
	$colorMap[String($e.id)]:=$e.rgb
End for each

$expanded:=New object()
var $projName : Object
$projName:=New object()
$esTasks:=ds.Tasks.all().orderBy("sortMain asc, sortSub asc")

For each ($t; $esTasks)
	$isProject:=($t.sortSub=1)
	If ($isProject)
		$expanded[String($t.sortMain)]:=$t.isExpanded
		$projName[String($t.sortMain)]:=$t.projectName
	Else
		// skip task rows of collapsed projects
		If (Not(Bool($expanded[String($t.sortMain)])))
			continue
		End if
	End if

	$row:=New object()
	$row.id:=$t.id
	$row.isProject:=$isProject
	$row.projectName:=$projName[String($t.sortMain)]
	$row.rowStyle:=(Choose($isProject; 1; 0))  // 1 = bold for project header rows
	If ($isProject)
		$row.label:=$t.projectName
		$row.assignee:=$t.assignee
	Else
		$row.label:="    "+$t.taskName
		$row.assignee:=""
	End if

	For ($d; 1; 31)
		$name:="fill"+Choose($d<10; "0"+String($d); String($d))
		$day:=$windowStart+$d-1
		$weekend:=((Day number($day)=1) || (Day number($day)=7))
		$covered:=($t.dateStart#!00/00/00!) && ($t.dateEnd#!00/00/00!) && ($t.dateStart<=$day) && ($day<=$t.dateEnd)
		If ($covered)
			$fill:=$colorMap[String($t.colorID)]
			If ($fill="")
				$fill:="#D0D0D0"
			End if
		Else
			$fill:=Choose($weekend; "#F2F2F2"; "")
		End if
		$row[$name]:=$fill
	End for

	$rows.push($row)
End for each

return $rows
