// Syncs the 編集 / 削除 buttons with the list box selection: 編集 is enabled
// when a task row is selected (a project header is edited by adding or via
// its own dialog from a double click), 削除 when any row is selected.
// Called on selection change and after every row rebuild (which clears the
// selection), so the buttons can never act on a stale row.
#DECLARE

var $sel : Object
$sel:=Form.selected

OBJECT SET ENABLED(*; "btnEdit"; ($sel#Null) && (Not(Bool($sel.isProject))))
OBJECT SET ENABLED(*; "btnDelete"; $sel#Null)
