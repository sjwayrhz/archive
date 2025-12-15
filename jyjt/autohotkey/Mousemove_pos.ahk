#Requires AutoHotkey v2.0

#HotIf WinActive("ahk_exe ArcheAge.exe")

; 全局变量存储四个坐标位置
global pos_q_x := 811
global pos_q_y := 11

global pos_w_x := 396
global pos_w_y := 101

global pos_e_x := 500
global pos_e_y := 200

global pos_r_x := 600
global pos_r_y := 300

; 热键: 按下Q时移动鼠标到Q位置
Q:: {
    global pos_q_x, pos_q_y
    MouseMove(pos_q_x, pos_q_y)
    ToolTip("鼠标移动到Q位置: (" pos_q_x ", " pos_q_y ")")
    SetTimer(() => ToolTip(), -2000)  ; 2秒后隐藏ToolTip
}

; 热键: 按下W时移动鼠标到W位置
W:: {
    global pos_w_x, pos_w_y
    MouseMove(pos_w_x, pos_w_y)
    ToolTip("鼠标移动到W位置: (" pos_w_x ", " pos_w_y ")")
    SetTimer(() => ToolTip(), -2000)  ; 2秒后隐藏ToolTip
}

; 热键: 按下E时移动鼠标到E位置
E:: {
    global pos_e_x, pos_e_y
    MouseMove(pos_e_x, pos_e_y)
    ToolTip("鼠标移动到E位置: (" pos_e_x ", " pos_e_y ")")
    SetTimer(() => ToolTip(), -2000)  ; 2秒后隐藏ToolTip
}

; 热键: 按下R时移动鼠标到R位置
R:: {
    global pos_r_x, pos_r_y
    MouseMove(pos_r_x, pos_r_y)
    ToolTip("鼠标移动到R位置: (" pos_r_x ", " pos_r_y ")")
    SetTimer(() => ToolTip(), -2000)  ; 2秒后隐藏ToolTip
}

; 热键: 当按下Esc键时，退出脚本
Esc:: ExitApp

#HotIf