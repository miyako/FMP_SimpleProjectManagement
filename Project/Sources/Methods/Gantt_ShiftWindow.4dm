// Shifts the Gantt window by the given number of days and refreshes.
// Called by the btnPrev/btnNext object methods and by the smoke test.
#DECLARE($days : Integer)

Form.windowStart:=Form.windowStart+$days
Gantt_Refresh
