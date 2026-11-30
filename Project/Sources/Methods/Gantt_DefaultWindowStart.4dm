// Returns the window start for a freshly opened Gantt. The original app's
// grid is data-centric (cnMin/cnMax calcs), so the port opens on the first
// month of the data; the 今日 button jumps to today. With an empty table
// (first launch before seeding) it falls back to today.
#DECLARE -> $start : Date

$start:=Current date
If (ds.Tasks.all().length>0)
	var $min : Date
	$min:=ds.Tasks.all().min("dateStart")
	If ($min#!00/00/00!)
		$start:=$min
	End if
End if
