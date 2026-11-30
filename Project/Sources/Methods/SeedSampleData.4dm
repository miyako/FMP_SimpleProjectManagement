// Seeds the sample data ported from the FileMaker original (Source/簡易プロジェクト管理.fmp12).
// Generated from an fmp2json dump of the original - do not edit the data by hand.
// Text is preserved verbatim, including the original quirks (a trailing space in
// the first project name, the 2027 project header row dated 2028).

var $status : Object
var $colors : Collection
var $tasks : Collection

If (ds.Tasks.all().length>0)
	return
End if

If (ds.Colors.all().length=0)
	$colors:=New collection()
	$colors.push(New object("id"; 1; "name"; "イエロー"; "code"; "01"; "rgb"; "#FFE97F"))
	$colors.push(New object("id"; 2; "name"; "グリーン"; "code"; "05"; "rgb"; "#B5E090"))
	$colors.push(New object("id"; 3; "name"; "ピンク"; "code"; "04"; "rgb"; "#FFB3D9"))
	$colors.push(New object("id"; 4; "name"; "ブルー"; "code"; "06"; "rgb"; "#A8D3F0"))
	$colors.push(New object("id"; 5; "name"; "オレンジ"; "code"; "07"; "rgb"; "#FFC28A"))
	$colors.push(New object("id"; 6; "name"; "グレー"; "code"; "09"; "rgb"; "#D0D0D0"))
	$colors.push(New object("id"; 7; "name"; "エメラルドグリーン"; "code"; "08"; "rgb"; "#7FDCC0"))
	$colors.push(New object("id"; 8; "name"; "パープル"; "code"; "0A"; "rgb"; "#C9A8E8"))
	$colors.push(New object("id"; 9; "name"; "サーモンピンク"; "code"; "0B"; "rgb"; "#FFAFA3"))
	$colors.push(New object("id"; 10; "name"; "ダークグレー"; "code"; "0C"; "rgb"; "#909090"))
	$status:=ds.Colors.fromCollection($colors)
End if

$tasks:=New collection()
	$tasks.push(New object("sortMain"; 1; "sortSub"; 1; "isExpanded"; True; "projectName"; "2024○○○○ゼリー "; "taskName"; ""; "dateStart"; !2024-01-09!; "dateEnd"; !2024-12-25!; "notes"; "○○○○ゼリー 2024年度開発プロジェクト"; "assignee"; "田中"; "colorID"; 1; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 2; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "企画検討"; "dateStart"; !2024-01-10!; "dateEnd"; !2024-02-28!; "notes"; "○○○○ゼリー全般の企画\n・材料選定\n・メディア\n・販路\n・etc"; "assignee"; ""; "colorID"; 2; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 3; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "材料選定"; "dateStart"; !2024-03-01!; "dateEnd"; !2024-04-30!; "notes"; "・産地\n・契約数\n・表記の有無"; "assignee"; ""; "colorID"; 3; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 4; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "試作・製品制作"; "dateStart"; !2024-05-06!; "dateEnd"; !2024-08-29!; "notes"; "・試作\n・試食\n・ブラインドテスト\n・アンケート\n・調整"; "assignee"; ""; "colorID"; 4; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 5; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "生産"; "dateStart"; !2024-10-10!; "dateEnd"; !2024-12-25!; "notes"; "・実生産→遠隔地用から\n"; "assignee"; ""; "colorID"; 5; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 6; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "メディア"; "dateStart"; !2024-07-15!; "dateEnd"; !2024-10-21!; "notes"; "・デザイン\n・印刷/包材手配\n・広告手配"; "assignee"; ""; "colorID"; 6; "isFinished"; False))
	$tasks.push(New object("sortMain"; 1; "sortSub"; 7; "isExpanded"; True; "projectName"; "○○○○ゼリー 2024"; "taskName"; "販促キャンペーン"; "dateStart"; !2024-12-02!; "dateEnd"; !2024-12-20!; "notes"; "CM\n街頭サンプリング\n各種販路出店キャンペーン"; "assignee"; ""; "colorID"; 7; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 1; "isExpanded"; False; "projectName"; "2025△△△△ヨーグルト"; "taskName"; ""; "dateStart"; !2025-01-06!; "dateEnd"; !2025-12-25!; "notes"; ""; "assignee"; "鈴木"; "colorID"; 8; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 2; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "企画検討"; "dateStart"; !2025-01-06!; "dateEnd"; !2025-02-25!; "notes"; "v"; "assignee"; ""; "colorID"; 9; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 3; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "材料選定"; "dateStart"; !2025-03-01!; "dateEnd"; !2025-04-20!; "notes"; "・産地\n・契約数\n・表記の有無"; "assignee"; ""; "colorID"; 10; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 4; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "試作・製品制作"; "dateStart"; !2025-05-20!; "dateEnd"; !2025-09-30!; "notes"; "・試作\n・試食\n・ブラインドテスト\n・アンケート\n・調整"; "assignee"; ""; "colorID"; 1; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 5; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "生産"; "dateStart"; !2025-10-08!; "dateEnd"; !2025-12-30!; "notes"; "・実生産→遠隔地用から\n"; "assignee"; ""; "colorID"; 2; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 6; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "メディア"; "dateStart"; !2025-09-22!; "dateEnd"; !2025-10-31!; "notes"; "・デザイン\n・印刷/包材手配\n・広告手配"; "assignee"; ""; "colorID"; 1; "isFinished"; False))
	$tasks.push(New object("sortMain"; 2; "sortSub"; 7; "isExpanded"; False; "projectName"; "△△△△ヨーグルト2025"; "taskName"; "販促キャンペーン"; "dateStart"; !2025-11-03!; "dateEnd"; !2025-12-15!; "notes"; "CM\n街頭サンプリング\n各種販路出店キャンペーン"; "assignee"; ""; "colorID"; 3; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 1; "isExpanded"; False; "projectName"; "2026□□□□アイス"; "taskName"; ""; "dateStart"; !2026-01-05!; "dateEnd"; !2026-12-10!; "notes"; "□□□□アイス2026年度開発プロジェクト"; "assignee"; "山田"; "colorID"; 4; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 2; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "企画検討"; "dateStart"; !2026-01-12!; "dateEnd"; !2026-02-25!; "notes"; "□□□□アイス2026\n・材料選定\n・メディア\n・販路\n・etc"; "assignee"; ""; "colorID"; 5; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 3; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "材料選定"; "dateStart"; !2026-03-02!; "dateEnd"; !2026-04-30!; "notes"; "・産地\n・契約数\n・表記の有無"; "assignee"; ""; "colorID"; 6; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 4; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "試作・製品制作"; "dateStart"; !2026-05-11!; "dateEnd"; !2026-09-30!; "notes"; "・試作\n・試食\n・ブラインドテスト\n・アンケート\n・調整"; "assignee"; ""; "colorID"; 7; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 5; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "生産"; "dateStart"; !2026-10-05!; "dateEnd"; !2026-12-30!; "notes"; "・実生産→遠隔地用から\n"; "assignee"; ""; "colorID"; 8; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 6; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "メディア"; "dateStart"; !2026-09-01!; "dateEnd"; !2026-10-26!; "notes"; "・デザイン\n・印刷/包材手配\n・広告手配"; "assignee"; ""; "colorID"; 9; "isFinished"; False))
	$tasks.push(New object("sortMain"; 3; "sortSub"; 7; "isExpanded"; False; "projectName"; "□□□□アイス2026"; "taskName"; "販促キャンペーン"; "dateStart"; !2026-11-05!; "dateEnd"; !2026-12-25!; "notes"; "CM\n街頭サンプリング\n各種販路出店キャンペーン"; "assignee"; ""; "colorID"; 10; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 1; "isExpanded"; False; "projectName"; "2027□□□□ゼリー"; "taskName"; ""; "dateStart"; !2028-01-05!; "dateEnd"; !2028-12-28!; "notes"; "2027□□□□ゼリープロジェクト"; "assignee"; "田中"; "colorID"; 1; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 2; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "企画検討"; "dateStart"; !2027-01-05!; "dateEnd"; !2027-02-26!; "notes"; "□□□□ゼリー2027\n・材料選定\n・メディア\n・販路\n・etc"; "assignee"; ""; "colorID"; 2; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 3; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "材料選定"; "dateStart"; !2027-03-01!; "dateEnd"; !2027-04-28!; "notes"; "・産地\n・契約数\n・表記の有無"; "assignee"; ""; "colorID"; 3; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 4; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "試作・製品制作"; "dateStart"; !2027-05-10!; "dateEnd"; !2027-09-03!; "notes"; "・試作\n・試食\n・ブラインドテスト\n・アンケート\n・調整"; "assignee"; ""; "colorID"; 4; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 5; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "生産"; "dateStart"; !2027-11-01!; "dateEnd"; !2027-12-28!; "notes"; "・実生産→遠隔地用から\n"; "assignee"; ""; "colorID"; 5; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 6; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "メディア"; "dateStart"; !2027-09-06!; "dateEnd"; !2027-10-29!; "notes"; "・デザイン\n・印刷/包材手配\n・広告手配"; "assignee"; ""; "colorID"; 6; "isFinished"; False))
	$tasks.push(New object("sortMain"; 4; "sortSub"; 7; "isExpanded"; False; "projectName"; "□□□□ゼリー2027"; "taskName"; "販促キャンペーン"; "dateStart"; !2027-11-01!; "dateEnd"; !2027-12-15!; "notes"; "CM\n街頭サンプリング\n各種販路出店キャンペーン"; "assignee"; ""; "colorID"; 7; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 1; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; ""; "dateStart"; !2028-01-05!; "dateEnd"; !2028-12-28!; "notes"; ""; "assignee"; "鈴木"; "colorID"; 8; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 2; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "企画検討"; "dateStart"; !2028-01-06!; "dateEnd"; !2028-03-03!; "notes"; "2028△△△△ヨーグルト\n・材料選定\n・メディア\n・販路\n・etc"; "assignee"; ""; "colorID"; 9; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 3; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "材料選定"; "dateStart"; !2028-03-06!; "dateEnd"; !2028-04-28!; "notes"; "・産地\n・契約数\n・表記の有無"; "assignee"; ""; "colorID"; 10; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 4; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "試作・製品制作"; "dateStart"; !2028-05-08!; "dateEnd"; !2028-09-01!; "notes"; "・試作\n・試食\n・ブラインドテスト\n・アンケート\n・調整"; "assignee"; ""; "colorID"; 1; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 5; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "生産"; "dateStart"; !2028-10-02!; "dateEnd"; !2028-12-28!; "notes"; "・実生産→遠隔地用から\n"; "assignee"; ""; "colorID"; 2; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 6; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "メディア"; "dateStart"; !2028-09-04!; "dateEnd"; !2028-10-27!; "notes"; "・デザイン\n・印刷/包材手配\n・広告手配"; "assignee"; ""; "colorID"; 3; "isFinished"; False))
	$tasks.push(New object("sortMain"; 5; "sortSub"; 7; "isExpanded"; False; "projectName"; "2028△△△△ヨーグルト"; "taskName"; "販促キャンペーン"; "dateStart"; !2028-10-30!; "dateEnd"; !2028-12-20!; "notes"; "CM\n街頭サンプリング\n各種販路出店キャンペーン"; "assignee"; ""; "colorID"; 4; "isFinished"; False))
$status:=ds.Tasks.fromCollection($tasks)
