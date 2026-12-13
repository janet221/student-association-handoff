Add-Type -AssemblyName System.Drawing
$dir = Join-Path (Get-Location) 'diagrams'
$font = New-Object System.Drawing.Font('Microsoft JhengHei', 16)
$small = New-Object System.Drawing.Font('Microsoft JhengHei', 13)
$bold = New-Object System.Drawing.Font('Microsoft JhengHei', 22, [System.Drawing.FontStyle]::Bold)
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(50,65,76), 2)
$arrow = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(50,65,76), 2.2)
$arrow.EndCap = [System.Drawing.Drawing2D.LineCap]::ArrowAnchor
$gray = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(239,243,242))
$ink = [System.Drawing.Brushes]::Black
$center = New-Object System.Drawing.StringFormat
$center.Alignment = 'Center'; $center.LineAlignment = 'Center'
function canvas($title) { $script:bmp = New-Object System.Drawing.Bitmap(1800,1100); $script:g = [System.Drawing.Graphics]::FromImage($bmp); $g.Clear([System.Drawing.Color]::White); $g.SmoothingMode='AntiAlias'; $g.TextRenderingHint='AntiAliasGridFit'; $g.DrawString($title,$bold,$ink,(New-Object System.Drawing.RectangleF(0,30,1800,60)),$center) }
function box($x,$y,$w,$h,$text) { $g.FillRectangle($gray,$x,$y,$w,$h);$g.DrawRectangle($pen,$x,$y,$w,$h);$g.DrawString($text,$font,$ink,(New-Object System.Drawing.RectangleF($x,$y,$w,$h)),$center) }
function procbox($x,$y,$w,$h,$num,$text) { $p=New-Object System.Drawing.Drawing2D.GraphicsPath; $d=40; $p.AddArc($x,$y,$d,$d,180,90);$p.AddArc(($x+$w-$d),$y,$d,$d,270,90);$p.AddArc(($x+$w-$d),($y+$h-$d),$d,$d,0,90);$p.AddArc($x,($y+$h-$d),$d,$d,90,90);$p.CloseFigure();$g.FillPath($gray,$p);$g.DrawPath($pen,$p);$g.DrawLine($pen,$x,($y+42),($x+$w),($y+42));$g.DrawString($num,$font,$ink,(New-Object System.Drawing.RectangleF($x,$y,$w,42)),$center);$g.DrawString($text,$font,$ink,(New-Object System.Drawing.RectangleF($x,($y+42),$w,($h-42))),$center);$p.Dispose() }
function store($x,$y,$w,$text) { $g.DrawLine($pen,$x,$y,($x+$w),$y);$g.DrawLine($pen,$x,($y+65),($x+$w),($y+65));$g.DrawLine($pen,$x,$y,$x,($y+65));$g.DrawLine($pen,($x+55),$y,($x+55),($y+65));$g.DrawString($text,$small,$ink,(New-Object System.Drawing.RectangleF($x,$y,$w,65)),$center) }
function line($x1,$y1,$x2,$y2,$label,$tx,$ty) { $g.DrawLine($arrow,$x1,$y1,$x2,$y2);if($label){$g.DrawString($label,$small,$ink,$tx,$ty)} }
function save($name) { $bmp.Save((Join-Path $dir $name),[System.Drawing.Imaging.ImageFormat]::Png);$g.Dispose();$bmp.Dispose() }
canvas 'Context Diagram｜環境資料流程圖'
box 80 260 260 110 "一般使用者`n（系員、下一屆幹部）"
box 80 700 260 110 "系學會成員`n（本屆、上屆）"
procbox 700 420 340 205 '0' "系學會協作`n與交接平台"
box 1390 300 300 100 "Supabase`n帳號驗證服務"
box 1390 750 300 100 'Google Drive'
line 340 290 700 450 '查詢活動、公告、交接' 385 260
line 700 495 340 340 '活動、公告、交接內容' 385 345
line 340 730 700 585 '登入、活動、公告、交接資料' 350 620
line 700 555 340 780 '登入與操作結果' 410 750
line 1040 465 1390 330 '登入驗證請求' 1100 340
line 1390 380 1040 520 '驗證結果' 1170 450
line 1040 605 1390 775 '雲端資料夾連結' 1120 690
line 1390 825 340 825 '成員透過連結開啟文件' 820 850
save 'context-reference.png'
canvas 'Level-0 Diagram｜第零層資料流程圖'
box 45 115 240 100 "系學會成員`n（本屆、上屆）"
box 45 500 240 100 "一般使用者`n（系員、下一屆幹部）"
box 1450 90 280 90 "Supabase`n帳號驗證服務"
procbox 550 115 260 150 '1' '登入驗證'
procbox 550 330 260 150 '2' "活動與`n月曆管理"
procbox 550 560 260 150 '3' '公告管理'
procbox 550 790 260 150 '4' '交接資料管理'
store 1350 350 310 'D1　活動資料'
store 1350 585 310 'D2　公告資料'
store 1350 815 310 'D3　交接資料'
line 285 145 550 145 '帳號、密碼' 315 110
line 550 225 285 195 '登入結果' 340 220
line 810 145 1450 125 '驗證請求' 1050 105
line 1450 165 810 220 '驗證結果' 1050 195
line 285 180 550 355 '活動資料' 315 285
line 285 530 550 425 '活動查詢' 315 445
line 550 460 285 575 '日期與狀態' 320 560
line 810 370 1350 370 '新增／更新活動' 970 335
line 1350 405 810 430 '活動資料' 1010 410
line 285 200 550 590 '公告資料' 305 640
line 285 550 550 635 '公告查詢' 315 600
line 550 675 285 600 '公告內容' 330 690
line 810 600 1350 600 '新增／修改／刪除' 950 565
line 1350 635 810 660 '公告資料' 1010 640
line 285 210 550 820 '交接草稿' 305 800
line 285 580 550 860 '交接查詢' 340 875
line 550 905 285 600 '便條紙、工作時程' 300 955
line 810 830 1350 830 '儲存交接' 1000 795
line 1350 865 810 890 '交接資料' 1010 870
save 'level0-reference.png'
canvas 'Use Case Diagram｜使用案例圖'
$g.DrawRectangle($pen,520,120,860,870);$g.DrawString('系學會協作與交接平台',$font,$ink,(New-Object System.Drawing.RectangleF(520,130,860,55)),$center)
function actor($x,$y,$label) { $g.DrawEllipse($pen,($x-20),$y,40,40);$g.DrawLine($pen,$x,($y+40),$x,($y+110));$g.DrawLine($pen,($x-45),($y+65),($x+45),($y+65));$g.DrawLine($pen,$x,($y+110),($x-40),($y+160));$g.DrawLine($pen,$x,($y+110),($x+40),($y+160));$g.DrawString($label,$font,$ink,(New-Object System.Drawing.RectangleF(($x-190),($y+170),380,80)),$center) }
function usecase($x,$y,$text) { $g.FillEllipse($gray,$x,$y,330,70);$g.DrawEllipse($pen,$x,$y,330,70);$g.DrawString($text,$font,$ink,(New-Object System.Drawing.RectangleF($x,$y,330,70)),$center) }
actor 260 340 "一般使用者`n（系員、下一屆幹部）"
actor 1540 440 "系學會成員`n（本屆、上屆）"
$items=@('瀏覽展示首頁','查看活動與共同月曆','查看與篩選公告','查看職位與活動交接','開啟 Google Drive','登入系學會帳號','新增／編輯月曆活動','建立／編輯／刪除公告','編輯職位交接草稿','編輯活動交接草稿')
for($i=0;$i -lt 10;$i++){ $y=200+$i*73;usecase 785 $y $items[$i]; if($i -lt 5){$g.DrawLine($pen,305,405,785,($y+35))};$g.DrawLine($pen,1495,505,1115,($y+35)) }
$g.DrawString('資料修改前須先登入',$small,$ink,1150,940)
save 'usecase-reference.png'
$font.Dispose();$small.Dispose();$bold.Dispose();$pen.Dispose();$arrow.Dispose();$gray.Dispose();$center.Dispose()
