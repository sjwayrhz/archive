#Requires AutoHotkey v2.0

; FileInstall commands
DirCreate "voice"
FileInstall "voice\countdown.mp3", A_WorkingDir "\voice\countdown.mp3", 1
FileInstall "voice\monitor_scarecrow_bar.mp3", A_WorkingDir "\voice\monitor_scarecrow_bar.mp3", 1
FileInstall "voice\confirm_no_mouse_keyboard.mp3", A_WorkingDir "\voice\confirm_no_mouse_keyboard.mp3", 1
FileInstall "voice\fire_buff_on.mp3", A_WorkingDir "\voice\fire_buff_on.mp3", 1

; black表示稻草人被敲击后的黑色血条
black:="|<>*49$23.zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzk"
fire:="|<>*119$21.zzlzzYDzU1zs0L004w103k02T001k40A001kE0S401U104800q407V0UsM7y31zkxzy7zzlzzyDzzXxzwzDzzkzzw3zU"

; Global variables
; 鼠标移动的临时坐标
global x0 := 481
global y0 := 461

; 房屋血条大致坐标
global x1 := 478
global y1 := 27
global x2 := 531
global y2 := 69

; 火焰buff大致坐标
global x3 := 482
global y3 := 65
global x4 := 526
global y4 := 102

; 按钮查找范围
global x5 := 135
global y5 := 295
global x6 := 1111
global y6 := 700


build:="|<>*145$30.z00Y1lU0Y1Uk041Um4YRlW4YXzW4YVUm4ZVUG4ZVUG4YVlnAYny1kYRU"
cancel:="|<>*144$44.7U00000KA0000071U00001U0yLXkwM0Ea9WMa0093E4BU0yEY3zQ6MY/0k71Y92EYBQl6EaNaFkA40Q76"
