// Headless smoke test for the port. Run with:
//   tool4d --startup-method=test_all --project=Project/FMP_SimpleProjectManagement.4DProject
// Gates on the PASS marker, never on the exit code (see the 4dcli skill).
#DECLARE($params : Object)

var $rows : Collection
var $row : Object

SeedSampleData

ASSERT(ds.Colors.all().length=10; "colors seeded")
ASSERT(ds.Tasks.all().length=35; "tasks seeded")

// window starts 2024-01-15: project 1 is expanded, the others collapsed
// -> 5 project header rows + 6 tasks of project 1 = 11 rows
$rows:=Gantt_BuildRows(!2024-01-15!)
ASSERT($rows.length=11; "collapsed projects hide their tasks")

$row:=$rows[0]
ASSERT($row.isProject; "row 0 is the project header")
ASSERT($row.label="2024○○○○ゼリー "; "project name verbatim (trailing space)")
ASSERT($row.assignee="田中"; "assignee on the header row")
ASSERT($row.fill01="#FFE97F"; "project 1 covers 2024-01-15 with color 1")

$row:=$rows[1]
ASSERT($row.label="    企画検討"; "task label indented")
ASSERT($row.projectName="2024○○○○ゼリー "; "task rows carry their project name")
ASSERT($row.fill01="#B5E090"; "task 企画検討 covers 2024-01-15 with color 2")
ASSERT($row.fill31="#B5E090"; "task 企画検討 still covers 2024-02-14")
ASSERT($row.assignee=""; "task rows carry no assignee")

$row:=$rows[6]
ASSERT($row.label="    販促キャンペーン"; "last task of project 1")
ASSERT($row.fill01=""; "販促キャンペーン does not cover 2024-01-15")

// collapsed project 2: its tasks are absent
var $i : Integer
var $found : Integer
$found:=0
For ($i; 0; $rows.length-1)
	If ($rows[$i].label="    企画検討@")
		// two projects both have 企画検討; only the expanded one is listed
		$found:=$found+1
	End if
End for
ASSERT($found=1; "only the expanded project lists its tasks")

// default window: today's 31-day window holds no sample task (data spans
// 2024-2028), so the Gantt must open on the earliest task date instead
ASSERT(Gantt_DefaultWindowStart=ds.Tasks.all().min("dateStart"); "default window falls back to the data range")
ASSERT(Gantt_DefaultWindowStart<!2025-01-01!; "default window is not today for past-only samples")

LOG EVENT(Into system standard outputs; "PASS test_all")
QUIT 4D
