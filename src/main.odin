package snake

import "core:fmt"
import rl "vendor:raylib"

main :: proc() {
    rl.InitWindow(800, 800, "Snake Game")
    rl.SetTargetFPS(60)
    // init
    game_data = init()

    for (!rl.WindowShouldClose()) {
        // update
        delta_time: f32 = rl.GetFrameTime()
        game_data.tick += delta_time
        handle_input(&game_data)

        for (game_data.tick >= 0.1) {
            update(&game_data)
            reset_tick(&game_data)
        }

        rl.BeginDrawing()
        rl.ClearBackground(rl.BLACK)

        // draw
        draw(&game_data)

        rl.EndDrawing()
    }
    rl.CloseWindow()
}
