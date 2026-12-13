Add-Type -AssemblyName System.Drawing
$dir=Join-Path (Get-Location) 'diagrams'
$f=New-Object Drawing.Font('Microsoft JhengHei',18);$s=New-Object Drawing.Font('Microsoft JhengHei',14);$title=New-Object Drawing.Font('Microsoft JhengHei',24,[Drawing.FontStyle]::Bold)
$black=New-Object Drawing.Pen([Drawing.Color]::FromArgb(55,62,67),2);$blue=New-Object Drawing.Pen([Drawing.Color]::FromArgb(46,80,112),3);$ink=[Drawing.Brushes]::Black;$fill=New-Object Drawing.SolidBrush([Drawing.Color]::FromArgb(238,242,241));$fmt=New-Object Drawing.StringFormat;$fmt.Alignment='Center';$fmt.LineAlignment='Center'
function canvas($label,$height=1200){$script:b=New-Object Drawing.Bitmap(2200,$height);$script:g=[Drawing.Graphics]::FromImage($b);$g.Clear([Drawing.Color]::White);$g.SmoothingMode='AntiAlias';$g.TextRenderingHint='AntiAliasGridFit';$g.DrawString($label,$title,$ink,(New-Object Drawing.RectangleF(0,30,2200,65)),$fmt)}
function txt($x,$y,$w,$h,$v,$font=$f){$g.DrawString($v,$font,$ink,(New-Object Drawing.RectangleF($x,$y,$w,$h)),$fmt)}
function rect($x,$y,$w,$h,$v){$g.FillRectangle($fill,$x,$y,$w,$h);$g.DrawRectangle($black,$x,$y,$w,$h);txt $x $y $w $h $v}
function procbox($x,$y,$w,$h,$n,$v){$p=New-Object Drawing.Drawing2D.GraphicsPath;$d=40;$p.AddArc($x,$y,$d,$d,180,90);$p.AddArc(($x+$w-$d),$y,$d,$d,270,90);$p.AddArc(($x+$w-$d),($y+$h-$d),$d,$d,0,90);$p.AddArc($x,($y+$h-$d),$d,$d,90,90);$p.CloseFigure();$g.FillPath($fill,$p);$g.DrawPath($black,$p);$g.DrawLine($black,$x,($y+40),($x+$w),($y+40));txt $x $y $w 40 $n;txt $x ($y+40) $w ($h-40) $v;$p.Dispose()}
function store($x,$y,$id,$v){$g.DrawLine($black,$x,$y,($x+330),$y);$g.DrawLine($black,$x,($y+80),($x+330),($y+80));$g.DrawLine($black,$x,$y,$x,($y+80));$g.DrawLine($black,($x+65),$y,($x+65),($y+80));txt $x $y 65 80 $id;txt ($x+65) $y 245 80 $v}
function route($points,$label,$lx,$ly,$lw){for($i=0;$i -lt $points.Count-1;$i++){ $a=$points[$i];$z=$points[$i+1];$g.DrawLine($blue,[int]$a[0],[int]$a[1],[int]$z[0],[int]$z[1]) };$a=$points[$points.Count-2];$z=$points[$points.Count-1];$x=[int]$z[0];$y=[int]$z[1];$dx=[Math]::Sign($z[0]-$a[0]);$dy=[Math]::Sign($z[1]-$a[1]);$p=[Drawing.Point[]]@((New-Object Drawing.Point($x,$y)),(New-Object Drawing.Point(($x-14*$dx+7*$dy),($y-14*$dy-7*$dx))),(New-Object Drawing.Point(($x-14*$dx-7*$dy),($y-14*$dy+7*$dx))));$g.FillPolygon([Drawing.Brushes]::SteelBlue,$p);if($label){txt $lx $ly $lw 30 $label $s}}
function save($n){$b.Save((Join-Path $dir $n),[Drawing.Imaging.ImageFormat]::Png);$g.Dispose();$b.Dispose()}
canvas 'Context Diagram｜環境資料流程圖'
rect 80 250 320 120 "一般使用者`n（系員、下一屆幹部）"
rect 80 810 320 120 "系學會成員`n（本屆、上屆）"
procbox 900 480 370 200 '0' "系學會協作`n與交接平台"
rect 1730 250 340 120 "Supabase`n帳號驗證服務"
route @(@(400,275),@(650,275),@(650,510),@(900,510)) '活動、公告、交接查詢' 420 235 300
route @(@(900,550),@(590,550),@(590,345),@(400,345)) '活動、公告、交接內容' 420 365 300
route @(@(400,835),@(650,835),@(650,610),@(900,610)) '帳號、活動、公告、交接資料' 400 850 400
route @(@(900,650),@(590,650),@(590,905),@(400,905)) '登入及操作結果' 430 930 260
route @(@(1270,515),@(1500,515),@(1500,275),@(1730,275)) '登入驗證請求' 1450 210 250
route @(@(1730,345),@(1560,345),@(1560,600),@(1270,600)) '驗證結果' 1580 375 180
save 'context-orthogonal.png'
canvas 'Level-0 Diagram｜第零層資料流程圖' 1800
rect 75 170 330 105 "系學會成員`n（本屆、上屆）";procbox 900 150 330 145 '1' '登入驗證';rect 1730 170 360 105 "Supabase`n帳號驗證服務"
route @(@(405,200),@(900,200)) '帳號與密碼' 540 165 210
route @(@(900,250),@(405,250)) '登入結果' 550 255 180
route @(@(1230,200),@(1730,200)) '驗證請求' 1390 165 180
route @(@(1730,250),@(1230,250)) '驗證結果' 1390 255 180
$rows=@(@(410,'2',"活動與`n月曆管理",'活動資料','活動查詢','活動日期與狀態','D1','活動資料'),@(850,'3','公告管理','新增／修改／刪除公告','公告查詢','公告內容','D2','公告資料'),@(1290,'4','交接資料管理','交接草稿','交接查詢','便條紙與工作時程','D3','交接資料'))
foreach($r in $rows){$y=$r[0];rect 75 $y 330 90 "系學會成員`n（本屆、上屆）";rect 75 ($y+210) 330 90 "一般使用者`n（系員、下一屆幹部）";procbox 900 ($y+70) 330 155 $r[1] $r[2];store 1730 ($y+105) $r[6] $r[7];route @(@(405,($y+45)),@(650,($y+45)),@(650,($y+100)),@(900,($y+100))) $r[3] 420 ($y+5) 380;route @(@(405,($y+255)),@(650,($y+255)),@(650,($y+195)),@(900,($y+195))) $r[4] 450 ($y+265) 240;route @(@(900,($y+165)),@(720,($y+165)),@(720,($y+285)),@(405,($y+285))) $r[5] 430 ($y+305) 340;route @(@(1230,($y+120)),@(1730,($y+120))) '寫入／更新' 1390 ($y+80) 200;route @(@(1730,($y+170)),@(1230,($y+170))) '讀取資料' 1390 ($y+175) 200}
save 'level0-orthogonal.png'
canvas 'Use Case Diagram｜使用案例圖' 1400
$g.DrawRectangle($black,550,115,1100,1150);txt 550 130 1100 50 '系學會協作與交接平台'
function actor($x,$y,$v){$g.DrawEllipse($black,($x-22),$y,44,44);$g.DrawLine($black,$x,($y+44),$x,($y+120));$g.DrawLine($black,($x-50),($y+75),($x+50),($y+75));$g.DrawLine($black,$x,($y+120),($x-45),($y+175));$g.DrawLine($black,$x,($y+120),($x+45),($y+175));txt ($x-200) ($y+180) 400 90 $v}
actor 270 500 "一般使用者`n（系員、下一屆幹部）";actor 1930 500 "系學會成員`n（本屆、上屆）"
$items=@('瀏覽展示首頁','查看活動與共同月曆','查看與篩選公告','查看職位與活動交接','開啟 Google Drive','登入系學會帳號','新增／編輯月曆活動','建立／編輯／刪除公告','編輯職位交接草稿','編輯活動交接草稿')
for($i=0;$i -lt 10;$i++){$y=215+$i*95;$g.FillEllipse($fill,870,$y,450,72);$g.DrawEllipse($black,870,$y,450,72);txt 870 $y 450 72 $items[$i];$cy=$y+36;if($i -lt 5){$g.DrawLine($black,320,575,680,575);$g.DrawLine($black,680,575,680,$cy);$g.DrawLine($black,680,$cy,870,$cy)};$g.DrawLine($black,1880,575,1530,575);$g.DrawLine($black,1530,575,1530,$cy);$g.DrawLine($black,1530,$cy,1320,$cy)}
txt 800 1190 600 40 '新增、編輯與刪除前需要登入' $s
save 'usecase-orthogonal.png'
