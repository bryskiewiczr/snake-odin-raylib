package snake

import rl "vendor:raylib"

WINDOW_WIDTH :: 400
WINDOW_HEIGHT :: 400
CELL_SIZE :: 20

main :: proc() {
    rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "Snake Game")
    rl.SetTargetFPS(60)
    // init
    game_data = init()

    for (!rl.WindowShouldClose() && !game_data.game_over) {
        // update
        delta_time: f32 = rl.GetFrameTime()
        game_data.tick += delta_time
        handle_input(&game_data)

        for (game_data.tick >= TICK_INTERVAL) {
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
