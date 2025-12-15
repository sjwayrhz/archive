#Requires AutoHotkey v2.0

; FileInstall commands
DirCreate "voice"
FileInstall "voice\countdown.mp3", A_WorkingDir "\voice\countdown.mp3", 1
FileInstall "voice\monitor_scarecrow_bar.mp3", A_WorkingDir "\voice\monitor_scarecrow_bar.mp3", 1
FileInstall "voice\confirm_no_mouse_keyboard.mp3", A_WorkingDir "\voice\confirm_no_mouse_keyboard.mp3", 1
FileInstall "voice\fire_buff_on.mp3", A_WorkingDir "\voice\fire_buff_on.mp3", 1

; black表示稻草人被敲击后的黑色血条
black := "|<>*50$24.zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzU"
fire := "|<>*121$21.zzlzzYDzU1zs0L004w103k02T001k40A001kE0S401k1048E0q407V0VsM7y73zkwzy7zzlzzyDzzXxzwz7zzkTw"

; Global variables
; 鼠标移动的临时坐标
global x0 := 500
global y0 := 348

; 房屋血条大致坐标
global x1 := 347
global y1 := 21
global x2 := 431
global y2 := 76

; 火焰buff大致坐标
global x3 := 343
global y3 := 53
global x4 := 420
global y4 := 116

; 按钮查找范围
global x5 := 29
global y5 := 141
global x6 := 1001
global y6 := 722

build := "|<>*145$30.z00Y1VU0Y1Uk041Um4YRlW4YnzW4YVUm4ZVUG4ZVUG4YVlnAYnz1oYRU"
cancel := "|<>*145$44.DU00000KA0000071U00001U0yLXkwM0Ea9aMa0092E4BU0yEg3zM6MY90k71g92EY9Rl6EaNaFkC40Q76"