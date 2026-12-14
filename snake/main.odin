package app

import rl "vendor:raylib"
import "game"
import "game_screens"
import "options"
import "audio"

main :: proc() {
    game_data: game.GameData = game.init()
    rl.InitWindow(
        game_data.game_settings.window_width,
        game_data.game_settings.window_height,
        game_data.game_settings.window_title
    )
    defer rl.CloseWindow()
    rl.InitAudioDevice()
    defer rl.CloseAudioDevice()
    game_audio: audio.GameAudio = audio.init_audio()

    rl.SetTargetFPS(60)
    rl.SetExitKey(nil)

    for (!rl.WindowShouldClose() && game_data.game_state != game.GameState.QuitGame) {

        rl.BeginDrawing()
        defer rl.EndDrawing()
        rl.ClearBackground(game_data.game_settings.color_palette.bg)

        #partial switch game_data.game_state {
            case game.GameState.RestartGame:
                game.reset_snake(&game_data.snake)
                game_data = game.init()
                game_data.game_state = game.GameState.Playing

            case game.GameState.MainMenu:
                game_screens.draw_main_menu(&game_data)

            case game.GameState.Paused:
                delta_time: f32 = 0.0
                game.handle_input(&game_data)
                game.draw(&game_data)

            case game.GameState.Playing:
                delta_time: f32 = rl.GetFrameTime()
                game_data.tick += delta_time
                game.handle_input(&game_data)
                for (game_data.tick >= options.TICK_INTERVAL) {
                    game.update(&game_data, &game_audio)
                    game.reset_tick(&game_data)
                }
                game.draw(&game_data)

            case game.GameState.GameOver:
                game_screens.draw_retry(&game_data)

            case game.GameState.QuitGame:
                /*
                 *  game.GameState.QuitGame exits
                 *  the while loop at line 17
                 *  so no manual action is necessary
                 */
        }
    }
    game.destroy_snake(&game_data.snake)
    audio.unload_sfx(&game_audio)
}
