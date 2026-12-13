package game_screens

import "core:fmt"
import rl "vendor:raylib"
import "../draw"
import "../options"
import "../game"

draw_main_menu :: proc(game_data: ^game.GameData) {
    rl.GuiSetStyle(.DEFAULT, cast(i32)rl.GuiDefaultProperty.TEXT_SIZE, rl.GuiGetFont().baseSize * 2)

    start_game: bool = rl.GuiButton(
        {
            cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
            cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2,
            button_width,
            button_height
        }, "Start Game"
    )

    game_difficulty: bool = rl.GuiButton(
    {
            cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
            cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2 + vertical_offset,
            button_width,
            button_height
        }, "Difficulty"
    )

    game_settings: bool = rl.GuiButton(
    {
        cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
        cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2 + 2*vertical_offset,
        button_width,
        button_height
    }, "Settings"
    )

    quit_game: bool = rl.GuiButton(
    {
        cast(f32)options.WINDOW_WIDTH / 2 - button_width / 2,
        cast(f32)options.WINDOW_HEIGHT / 2 - button_height / 2 + 3*vertical_offset,
        button_width,
        button_height
    }, "Quit"
    )

    switch {
        case start_game:
            game_data.game_state = game.GameState.Playing
        case game_difficulty:
            fmt.println("Difficulty")
        case game_settings:
            fmt.println("Settings")
        case quit_game:
            game_data.game_state = game.GameState.QuitGame
    }
}