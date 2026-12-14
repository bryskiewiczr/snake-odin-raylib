package draw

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
        w - 1,
        h - 1,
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

//draw_rect_with_borders_and_text :: proc(
//    x, y: i32,
//    w, h: i32,
//    fill_color: rl.Color,
//    border_color: rl.Color,
//    text: cstring,
//    font_size: i32,
//    text_color: rl.Color
//) {
//    rl.DrawRectangle(
//        x,
//        y,
//        w,
//        h,
//        fill_color
//    )
//    rl.DrawRectangleLines(
//        x,
//        y,
//        w,
//        h,
//        border_color
//    )
//    text_size: i32 = rl.MeasureText(text, font_size)
//    rl.DrawText(
//        text,
//        x + ((w - text_size) / 2),
//        y + ((h - font_size) / 2),
//        font_size,
//        text_color
//    )
//}
