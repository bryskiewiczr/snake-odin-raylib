package game_screens

import "core:fmt"
import rl "vendor:raylib"
import "../draw"
import "../options"
import "../game"

dropdown_edit : bool = false
active_option: i32 = 0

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


    if (rl.GuiDropdownBox({100, 100, 300, 20}, "Retro;Cyber;Earth;Neon;Pastel", &active_option, dropdown_edit) != 0) {
        dropdown_edit = !dropdown_edit

        if active_option == 0 { game_data.game_settings.color_palette = draw.PALETTE_RETRO }
        if active_option == 1 { game_data.game_settings.color_palette = draw.PALETTE_CYBER }
        if active_option == 2 { game_data.game_settings.color_palette = draw.PALETTE_EARTH }
        if active_option == 3 { game_data.game_settings.color_palette = draw.PALETTE_NEON }
        if active_option == 4 { game_data.game_settings.color_palette = draw.PALETTE_PASTEL }
    }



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