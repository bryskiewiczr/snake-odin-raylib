package game_screens

import rl "vendor:raylib"
import "../options"
import "../game"

draw_retry :: proc(game_data: ^game.GameData) {
    rl.GuiSetStyle(.DEFAULT, cast(i32)rl.GuiDefaultProperty.TEXT_SIZE, rl.GuiGetFont().baseSize * 2)

    font_size: i32 = 32
    game_over_text: cstring = "Game Over"
    game_over_size: i32 = rl.MeasureText(game_over_text, font_size)
    score_size: i32 = rl.MeasureText(game_data.score.score_str, font_size)

    rl.DrawText(
        game_over_text,
        (options.WINDOW_WIDTH / 2) - (game_over_size / 2),
        (options.WINDOW_HEIGHT / 3) - font_size * 2,
        font_size,
        game_data.game_settings.color_palette.ui_text
    )
    rl.DrawText(
        game_data.score.score_str,
        (options.WINDOW_WIDTH / 2) - (score_size / 2),
        (options.WINDOW_HEIGHT / 3),
        font_size,
        game_data.game_settings.color_palette.ui_text
    )

    retry_game: bool = rl.GuiButton(
        {
            cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
            cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2,
            button_width,
            button_height
        }, "Try Again"
    )

    quit_game: bool = rl.GuiButton(
        {
            cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
            cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2 + vertical_offset,
            button_width,
            button_height
        }, "Quit"
    )

    switch {
    case retry_game:
        game_data.game_state = game.GameState.RestartGame
    case quit_game:
        game_data.game_state = game.GameState.QuitGame
    }
}