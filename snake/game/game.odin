package game

import rl "vendor:raylib"
import "../options"
import "../audio"
import "../draw"

GameSettings :: struct {
    window_title: cstring,
    window_width: i32,
    window_height: i32,
    cell_size: i32,
    is_fullscreen: bool,
    color_palette: draw.Palette,
    master_volume: f32,
    music_volume: f32,
    sfx_volume: f32,
    is_muted: bool
}

DifficultySettings :: struct {
//    cell_size: int
}

GameData :: struct {
    tick: f32,
    score: Score,
    snake: Snake,
    food: Food,
    game_over: bool,
    game_settings: GameSettings,
    game_state: GameState
}

// Global Game Data Struct
game_data: GameData = {}

init :: proc() -> GameData {
    game_data.tick = 0.0
    game_data.snake = init_snake()
    game_data.food = init_food()
    game_data.score = init_score()
    game_data.game_over = false
    game_data.game_settings = {
        window_title = "Snake Game",
        window_height = options.WINDOW_HEIGHT,
        window_width = options.WINDOW_WIDTH,
        color_palette = draw.PALETTE_CYBER,
        cell_size = options.CELL_SIZE
    }
    game_data.game_state = GameState.MainMenu
    return game_data
}

update :: proc(game_data: ^GameData, game_audio: ^audio.GameAudio) {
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
        rl.PlaySound(game_audio.eat_sound)
    }

    // Self collision check
    for i : int = 1; i < len(snake.segments); i += 1 {
        if rl.Vector2Equals(get_head(snake).pos, snake.segments[i].pos) {
            game_data.game_state = GameState.GameOver
        }
    }

    // Boundaries check
    switch {
        case get_head(snake).pos.x >= options.WINDOW_WIDTH / options.CELL_SIZE:
            fallthrough
        case get_head(snake).pos.x < 0:
            fallthrough
        case get_head(snake).pos.y >= options.WINDOW_HEIGHT / options.CELL_SIZE:
            fallthrough
        case get_head(snake).pos.y < 0:
            game_data.game_state = GameState.GameOver
    }
}

draw :: proc(game_data: ^GameData) {
    draw_score(game_data)
    draw_snake(game_data)
    draw_food(game_data)

    if game_data.game_state == GameState.Paused {
        draw_pause_text()
    }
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
        case rl.IsKeyPressed(rl.KeyboardKey.ESCAPE):
            game_data.game_state = GameState.Paused if game_data.game_state != GameState.Paused else GameState.Playing
    }
}

reset_tick :: proc(game_data: ^GameData) {
    game_data.tick -= options.TICK_INTERVAL
}

draw_pause_text :: proc() {
    font_size: i32 = 32
    text1: cstring = "Game is Paused"
    text2: cstring = "(ESC) to continue"
    text_size: i32 = rl.MeasureText(text1, font_size)
    text1_size: i32 = rl.MeasureText(text1, font_size)
    text2_size: i32 = rl.MeasureText(text2, font_size)
    vertical_offset: i32 = font_size + (font_size / 2)
    rl.DrawText(
        text1,
        (options.WINDOW_WIDTH / 2) - (text1_size / 2),
        options.WINDOW_HEIGHT / 3,
        32,
        rl.WHITE
    )
    rl.DrawText(
        text2,
        (options.WINDOW_WIDTH / 2) - (text2_size / 2),
        options.WINDOW_HEIGHT / 3 + vertical_offset,
        32,
        rl.WHITE
    )
}
