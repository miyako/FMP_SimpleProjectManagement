# Port notes — 簡易プロジェクト管理 → 4D 21.2

Notes, chokepoints, and findings collected while porting the FileMaker
sample at <https://content.claris.com/jpapps/0138> to a 4D 21.2 project.
Tested on 4D 21.2 LTS build 100691/100694 (macOS).

## Porting decisions

- **One table for header and task rows.** The original 工程 table stores a
  project header row (`nSortSub=1`) followed by its task rows
  (`nSortSub≥2`) in the same table; the Gantt is a flat list where header
  rows are bold and toggle the visibility of the rows below them. The port
  keeps exactly this model (`Tasks` with `sortMain`/`sortSub`) — it makes
  the expansion flag trivially persistent and preserves the original's
  record ordering semantics (new tasks sort last in their project).
- **Calculated Gantt repetitions → display-time computation.** The original
  computes 43 day repetitions (`cdDay01–43`, `cTarget01–43`) plus
  `cnMin/cnMax/cnCount/gdToday` per record. The port drops all of them and
  computes fills at display time in `Gantt_BuildRows`: one row object per
  record with `fill01…fill31` color strings, consumed by the list box's
  per-column `rowFillSource` (`This.fillNN`). 31 columns (one month) are
  rendered; the original's 43 covered a 6-week window.
- **System globals → form state.** The original's window start date and
  selection live in `Form.windowStart` / `Form.selected`.
- **The Gantt opens on the data, not on today.** The original computes the
  grid extent from `cnMin`/`cnMax`; a naive port that defaults the window to
  `Current date` shows an (almost) empty grid whenever the sample data is
  from a past year — the first-launch report this note was written after.
  `Gantt_DefaultWindowStart` opens on `min(dateStart)` (today only when the
  table is empty); `今日` still jumps to today.
- **Audit columns dropped; `nFlg_Finish` kept** in the schema for fidelity
  (the sample UI never uses it). The `c1` flag column of the original is
  ignored.
- **Journal disabled** (`journal_file_enabled="false"`) — it is a demo.
- **UI language stays Japanese; no XLIFF.**
- **Palette RGB are approximations** of the FileMaker swatches (mapped in
  `SeedSampleData`); the original `code` values (`01`…`0C`) are kept.

## Chokepoints

1. **Text objects ignore `dataSource`.** The range label
   (`2024/01/15 - 2024/02/14`) must be a *non-enterable input*, not a text
   object — a text object renders its static `text` and never the bound
   expression. Verified on 21.2.
2. **`dateFormat` accepts only the schema enum.** Custom patterns such as
   `yyyy/MM/dd` are accepted by the runtime but rejected by the form JSON
   schema (`systemShort|systemMedium|systemLong|iso8601|rfc822|short|…`).
   Also, `iso8601` renders `2026-11-30T00:00:00` — with the time. Use
   `systemShort` and format strings in code where a custom pattern is
   needed (`String($d; "yyyy/MM/dd")`).
3. **Legacy resizing grows the last column.** With `resizingMode: "legacy"`
   the list box gives spare width to the last column. With only 11 rows
   there is no vertical scrollbar, so the list box must be sized to the
   exact column sum (230+90+31×22 = 1002) or every capture shows a 37px
   last day column.
4. **Date display**: `String($d; ISO date)` includes `T00:00:00`; use a
   picture (`String($d; "yyyy/MM/dd")`).
5. **`dataClass.count()` does not exist** in 4D 21 (runtime error −10729
   "Unknown member method"). The LSP warning 550.2 about it is *correct* —
   use `ds.X.all().length`.
6. **Synthetic events cannot drive the UI in this environment.** The host
   app lacks Screen Recording/Accessibility, so `screencapture` sees no app
   windows and CGEvent clicks go nowhere; inside 4D, `POST CLICK` to the
   form's process did not dispatch to buttons either (tried form-local,
   window-local, and screen-global coordinates). UI verification therefore
   used: headless logic tests, `FORM SCREENSHOT` (which works even when the
   window is not composited on screen), and `CALL FORM` drivers that invoke
   the same project methods the handlers call — the handlers were
   refactored into `Gantt_ShiftWindow` / `Gantt_ToggleExpand` so the test
   path and the button path share one implementation.
7. **List box columns are enterable by default** (official docs,
   properties_Entry). In a display grid like this Gantt every cell shows a
   computed property of a detached row object (`This.label`, `This.blank`),
   so an edit would write into `Form.rows` only — never saved, silently
   discarded by the next refresh — and a double-click would start cell
   editing instead of opening the task editor. All 33 columns therefore
   declare `"enterable": false`; `On Double Clicked` still fires on
   non-enterable columns.
8. **The list box clears `Form.selected` when rows are rebuilt.** After a
   toggle + refresh the selection binding writes Null back. `Gantt_Refresh`
   therefore remembers the selected row id, rebuilds and re-selects it
   (`LISTBOX SELECT ROW` — needs a form window, so it is guarded with
   `Current form window#0` for windowless offscreen renders). The
   ◀ / 今日 / ▶ buttons are `"focusable": false` so clicking them leaves
   the focus and the highlight in the list box.

## 4D findings worth reusing

- **Strict left-to-right evaluation.** `$a = $b + 1` is parsed as
  `($a = $b) + 1` (Boolean + Integer → error 15 "This operation is not
  compatible with the two arguments"), *not* `$a = ($b + 1)`. Always
  parenthesize: `ASSERT($x=($n+1); …)`. The LSP does not flag it.
- **`Is Null date` / `Is Undefined` are not commands** (compile syntax
  errors). Use `($d=!00/00/00!)` and `Undefined($x)`.
- **`CONFIRM` returns no value** — it sets the `OK` system variable
  (1 = OK, 0 = Cancel; official docs example uses `If(OK=1)`). Assigning
  its "result" (`$b:=Confirm(…)`) passes both LSP toolchains silently and
  yields nothing at runtime, so the guarded branch never runs. Use
  `Confirm(…)` as a statement, then test `OK`.
- **ORDA deletion is `.drop()`**, not `.delete()`.
- **`TEXT TO DOCUMENT` rejects absolute POSIX paths** ("A valid posix path
  was expected") in this context; `File("/abs/path").setText(…)` works.
- **`FORM SCREENSHOT` works without on-screen compositing** — the reliable
  capture path where `screencapture` cannot see app windows. Flatten the
  partially transparent PNG afterwards (dark-appearance artifact).
- **fmp2json emits FileMaker PUA characters** (U+E000–U+F8FF) as trailing
  markers in values (`'01\ue000'`); strip the range when porting data.
- **Sample-data quirks preserved verbatim**: record 1 name has a trailing
  space (`2024○○○○ゼリー `), record 22 (`2027□□□□ゼリー`) carries 2028
  dates, and every project has exactly 6 tasks — so an all-expanded view is
  5 + 30 = 35 rows and the default view is 11.

## Verification performed

- `test_all` (headless): seeding + row building (counts, labels, fills,
  weekend shading, collapse behavior) — **PASS**.
- `test_editor` (headless, on a data copy): TaskEdit init bindings, save
  persistence, both validation rejections, linked registration into an
  existing project (sorted last, color linked), new-project creation
  (header only when the task name is empty, assignee stored on the header)
  — **PASS**.
- Live-form drivers via `CALL FORM`: window shift ±7 days updates the range
  label and day headers; expansion toggle round-trips 11 ↔ 17 rows and
  persists `isExpanded` — **PASS**.
- `FORM SCREENSHOT` captures of the Gantt (2024-01-15 window) and the
  TaskEdit dialog, pixel-checked against the expected palette colors and
  column geometry — see `Documentation/images/`.
- Static gates: `4dlsp check-syntax` clean; both forms valid against the
  4D form JSON schema (`boon`); no visual overlaps
  (`form_layout_calc.py --align`).
