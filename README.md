# 簡易プロジェクト管理 (Simple Project Management) — 4D port

A 4D 21.2 port of the Claris FileMaker sample app
[簡易プロジェクト管理](https://content.claris.com/jpapps/0138)
(合同会社イボルブ, 2024/02/22) — a Japanese-language Gantt-chart project
manager with expandable project rows, a 31-day scrollable day grid, and a
task editor dialog.

The port keeps the original's data model and behavior while replacing the
FileMaker implementation techniques (calculated repetition fields, portal
rows, script triggers) with 4D equivalents (ORDA, a collection list box with
per-cell `rowFillSource`, form methods).

![Gantt view](Documentation/images/gantt-2024.png)

![Task editor](Documentation/images/taskedit-new.png)

## Running

Open `Project/FMP_SimpleProjectManagement.4DProject` with 4D 21.2 (LTS or
later). On first launch the database file is created and
`SeedSampleData` loads the sample data of the original app verbatim
(5 projects × 6 tasks, the 10-color palette, the original Japanese text
including the trailing space of `2024○○○○ゼリー `).

`Start` (the startup method) opens the `Gantt` form window.

## Features

- **Gantt view** — one row per record; project header rows (`sortSub = 1`)
  expand/collapse their task rows on double click (the expansion flag is
  persisted, like the original's `nFlg_Expand`).
- **31-day window** — `◀ / 今日 / ▶` shift the window by ±7 days or jump to
  today; day headers and the `yyyy/MM/dd - yyyy/MM/dd` range label update.
  Like the original's data-centric grid (`cnMin`/`cnMax`), a fresh open
  lands on the first month of the data, not on today — so the sample's
  2024 projects are visible immediately.
- **Per-cell coloring** — each day cell is filled with the task's palette
  color on working days inside `開始日…終了日`, with weekend shading
  (`#F2F2F2`) and a neutral fallback for unassigned colors.
- **Task editor** — double click a task row (or 追加 / 編集) opens a modal
  dialog with project/color dropdowns and date pickers. Double clicking an
  **empty day cell** opens the add dialog with the clicked date and the
  row's project pre-selected; a **filled day cell** opens the editor for
  that row's record. New tasks use the original's *linked registration*:
  attach to an existing project (sorted last) or create a new project
  header row; an empty task name creates the project header only.
- **Selection-aware buttons** — 編集 is enabled while a task row is
  selected, 削除 while any row is selected; both disable when the rows are
  rebuilt (which clears the selection). The list is single-select.
- **Stable selection** — the ◀ / 今日 / ▶ buttons are not focusable, so
  clicking them leaves the focus (and the highlight) in the list box, and
  `Gantt_Refresh` re-selects the previously selected row after rebuilding
  the rows, so the selection also survives a window shift.
- **Project popup lock** — opened from a selected row (追加 with a
  selection, 編集, or a double click on a cell), the dialog pre-selects
  that row's project and disables the popup; opened from 追加 with no
  selection, the popup stays enabled for choosing a project.
- **削除** deletes a task row, or the whole project (header + tasks) for a
  project row, after confirmation.

## Data model

| FileMaker | 4D | Notes |
|---|---|---|
| 工程 table | `Tasks` dataclass | header rows (`sortSub=1`) and task rows (`sortSub≥2`) in one table, like the original |
| nSortMain / nSortSub | `sortMain` / `sortSub` | project number / row order within the project |
| nFlg_Expand | `isExpanded` | persisted expansion flag |
| tプロジェクト名 / t作業名 | `projectName` / `taskName` | |
| d開始日 / d終了日 | `dateStart` / `dateEnd` | |
| t備考 / t担当者 | `notes` / `assignee` | |
| Fk_カラー設定 | `colorID` → `Colors` relation | |
| nFlg_Finish | `isFinished` | kept for fidelity; unused by the sample UI |
| カラー一覧 table | `Colors` dataclass | 10 rows, `code` is the original's hex code (`01`…`0C`) |
| cdDay01–43, cTarget01–43 (calcs) | — | replaced by display-time computation in `Gantt_BuildRows` |
| cnMin / cnMax / cnCount / gdToday (calcs) | — | replaced by `Form.windowStart` state |
| audit columns | — | dropped |

The RGB values for the palette are approximations of the FileMaker swatches
(see `SeedSampleData`).

## Tests

Headless tests run under `tool4d` (no GUI needed):

```sh
TOOL4D="/Applications/4D 21.2 LTS (100694)/tool4d.app/Contents/MacOS/tool4d"
"$TOOL4D" --skip-onstartup --startup-method=test_all \
    --project="$PWD/Project/FMP_SimpleProjectManagement.4DProject" \
    --data="$PWD/Data/data.4DD" --create-data
# → stdout ends with "PASS test_all"
```

`test_all` verifies seeding and the row-building logic (row count, header
labels, fill colors, weekend shading, collapsed projects hidden).
`test_editor` exercises the TaskEdit dialog logic headlessly via `FORM LOAD`
(init bindings, save, validation rejections, linked registration for both
existing and new projects); it mutates data, so run it against a copy:

```sh
cp -R Data /tmp/testdata
"$TOOL4D" --skip-onstartup --startup-method=test_editor \
    --project="$PWD/Project/FMP_SimpleProjectManagement.4DProject" \
    --data=/tmp/testdata/data.4DD
# → stdout ends with "PASS test_editor"
```

Gate on the `PASS` marker, never on the exit code — a failed `ASSERT` still
exits 0.

## Layout

- `Project/Sources/Methods/` — `Start`, `SeedSampleData`, `Gantt_*` (row
  building, refresh, window shift, expansion toggle), `TaskEdit_*`,
  `Task_OpenEditor`, and the two `test_*` methods.
- `Project/Sources/Forms/Gantt/` — the main window (`form.4DForm`,
  `method.4dm`, `ObjectMethods/` for the five buttons).
- `Project/Sources/Forms/TaskEdit/` — the editor dialog.
- `Documentation/port-notes.md` — porting decisions, chokepoints, and
  4D findings collected during the port.

## Credits

Original FileMaker sample by 合同会社イボルブ, published by Claris on
<https://content.claris.com/jpapps/0138>. Ported to 4D as a sample.
