package snake

import rl "vendor:raylib"

WINDOW_WIDTH :: 800
WINDOW_HEIGHT :: 800
CELL_SIZE :: 20

GameSettings :: struct {
    window_width: int,
    window_height: int,
    cell_size: int
}

GameData :: struct {
    tick: f32,
    score: int,
    snake: Snake,
    game_over: bool,
    game_settings: GameSettings
}

// Global Game Data Struct
game_data: GameData = {}

init :: proc() -> GameData {
    snake: Snake = init_snake()
    game_data.tick = 0.0
    game_data.snake = init_snake()
    game_data.score = 0
    game_data.game_over = false
    game_data.game_settings = {
        window_height = WINDOW_HEIGHT,
        window_width = WINDOW_WIDTH,
        cell_size = CELL_SIZE
    }
    return game_data
}

update :: proc(game_data: ^GameData) {
    snake: ^Snake = &game_data.snake
    direction: Direction = snake.direction

    /*
    *  Move the Snake
    *  Each Update tick get current and new head positions
    *  Create and inject a new head element at new head position
    *  Pop the last element of the snake (old tail)
    */
    cur_head_pos: rl.Vector2 = snake.segments[0].pos
    new_head_pos: rl.Vector2 = cur_head_pos + Direction_Vectors[direction] * CELL_SIZE
    new_head: SnakeSegment = {new_head_pos}
    inject_at(&snake.segments, 0, new_head)
    pop(&snake.segments)
}

draw :: proc(game_data: ^GameData) {
    draw_snake(&game_data.snake)
}

handle_input :: proc(game_data: ^GameData) {
    snake: ^Snake = &game_data.snake

    cur_direction: Direction = snake.direction
    req_direction: Direction = cur_direction  // initialize as current direction

    switch {
        case rl.IsKeyPressed(rl.KeyboardKey.LEFT):
            req_direction = Direction.Left
        case rl.IsKeyPressed(rl.KeyboardKey.RIGHT):
            req_direction = Direction.Right
        case rl.IsKeyPressed(rl.KeyboardKey.UP):
            req_direction = Direction.Up
        case rl.IsKeyPressed(rl.KeyboardKey.DOWN):
            req_direction = Direction.Down
    }

    /*
    *  Check if current and requested vectors are opposite
    *  e.g. Left and Right. If so, simply ignore the input
    *  and set requested direction to current direction/
    */
    if Direction_Vectors[req_direction] + Direction_Vectors[cur_direction] == rl.Vector2Zero() {
        req_direction = cur_direction
    }

    snake.direction = req_direction
}

reset_tick :: proc(game_data: ^GameData) {
    game_data.tick = 0.0
}