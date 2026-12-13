package game_screens

import "core:fmt"
import rl "vendor:raylib"
import "../draw"
import "../options"
import "../game"

draw_retry :: proc(game_data: ^game.GameData) {
    rl.GuiSetStyle(.DEFAULT, cast(i32)rl.GuiDefaultProperty.TEXT_SIZE, rl.GuiGetFont().baseSize * 2)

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