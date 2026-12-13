package snake

import rl "vendor:raylib"

draw_rect_with_borders :: proc(
    x, y: i32,
    w, h: i32,
    fill_color: rl.Color,
    border_color: rl.Color
) {
    rl.DrawRectangle(
        x,
        y,
        w,
        h,
        fill_color
    )
    rl.DrawRectangleLines(
        x,
        y,
        w,
        h,
        border_color
    )
}