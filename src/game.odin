package snake

import rl "vendor:raylib"

TICK_INTERVAL :: 0.1

GameSettings :: struct {
    window_width: int,
    window_height: int,
    cell_size: int
}

GameData :: struct {
    tick: f32,
    score: Score,
    snake: Snake,
    food: Food,
    game_over: bool,
    game_settings: GameSettings
}

// Global Game Data Struct
game_data: GameData = {}

init :: proc() -> GameData {
    snake: Snake = init_snake()
    game_data.tick = 0.0
    game_data.snake = init_snake()
    game_data.food = init_food()
    game_data.score = init_score()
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
    food: ^Food = &game_data.food

    /*
    *  Each update call verify if the next_direction is not
    *  opposite of current_direction (180 turn)
    */
    if Direction_Vectors[snake.next_direction] + Direction_Vectors[snake.current_direction] != rl.Vector2(0) {
        snake.current_direction = snake.next_direction
    }

    /*
    *  Move the Snake
    *  Each Update tick get current and new head positions
    *  Create and inject a new head element at new head position
    *  Pop the last element of the snake (old tail)
    */
    cur_head_pos: rl.Vector2 = get_head(snake).pos
    new_head_pos: rl.Vector2 = cur_head_pos + Direction_Vectors[snake.current_direction]
    new_head: SnakeSegment = {new_head_pos}
    inject_at(&snake.segments, 0, new_head)
    pop(&snake.segments)

    // Food collision
    if rl.Vector2Equals(get_head(snake).pos, food.pos) {
        move_food(food, snake)
        add_snake_element(snake, get_tail(snake).pos)
        add_score(game_data)
    }

    // Self collision check
    for i : int = 1; i < len(snake.segments); i += 1 {
        if rl.Vector2Equals(get_head(snake).pos, snake.segments[i].pos) {
            game_data.game_over = true
        }
    }

    // Boundaries check
    switch {
        case get_head(snake).pos.x >= WINDOW_WIDTH / CELL_SIZE:
            fallthrough
        case get_head(snake).pos.x < 0:
            fallthrough
        case get_head(snake).pos.y >= WINDOW_HEIGHT / CELL_SIZE:
            fallthrough
        case get_head(snake).pos.y < 0:
            game_data.game_over = true
    }
}

draw :: proc(game_data: ^GameData) {
    draw_snake(&game_data.snake)
    draw_food(&game_data.food)
    draw_score(&game_data.score)
}

handle_input :: proc(game_data: ^GameData) {
    snake: ^Snake = &game_data.snake

    switch {
        case rl.IsKeyPressed(rl.KeyboardKey.LEFT):
            snake.next_direction = Direction.Left
        case rl.IsKeyPressed(rl.KeyboardKey.RIGHT):
            snake.next_direction = Direction.Right
        case rl.IsKeyPressed(rl.KeyboardKey.UP):
            snake.next_direction = Direction.Up
        case rl.IsKeyPressed(rl.KeyboardKey.DOWN):
            snake.next_direction = Direction.Down
    }
}

reset_tick :: proc(game_data: ^GameData) {
    game_data.tick -= TICK_INTERVAL
}
