package game

import rl "vendor:raylib"
import "../draw"
import "../options"

START_LENGTH : int : 30
START_POSITION : rl.Vector2 : {
    (options.WINDOW_WIDTH / options.CELL_SIZE) / 2,
    (options.WINDOW_HEIGHT / options.CELL_SIZE) / 2
}

Direction :: enum {
    Left,
    Right,
    Up,
    Down,
}

Direction_Vectors := [Direction]rl.Vector2 {
    .Left =     rl.Vector2{ -1, 0 },
    .Right =    rl.Vector2{ 1, 0 },
    .Up =       rl.Vector2{ 0, -1 },
    .Down =     rl.Vector2{ 0, 1 },
}

SnakeSegment :: struct {
    pos: rl.Vector2
}

Snake :: struct {
    segments: [dynamic]SnakeSegment,
    current_direction: Direction,
    next_direction: Direction
}

init_snake :: proc() -> Snake {
    snake : Snake = { make([dynamic]SnakeSegment), Direction.Right, Direction.Right }
    snake.current_direction = Direction.Right
    snake.next_direction = Direction.Right

    for i : int = 0; i < START_LENGTH; i += 1 {
        x : f32 = (START_POSITION.x - cast(f32)i)
        y : f32 = START_POSITION.y
        append(&snake.segments,
        SnakeSegment{ { x, y } }
        )
    }
    return snake
}

destroy_snake :: proc(snake: ^Snake) {
    delete(snake.segments)
}

reset_snake :: proc(snake: ^Snake) {
    destroy_snake(snake)
    snake^ = init_snake()
}

add_snake_element :: proc(snake: ^Snake, pos: rl.Vector2) {
    append(
    &snake.segments,
    SnakeSegment{ pos }
    )
}

get_head :: proc(snake: ^Snake) -> SnakeSegment {
    return snake.segments[0]
}

get_tail :: proc(snake: ^Snake) -> SnakeSegment {
    return snake.segments[len(snake.segments) - 1]
}

draw_snake :: proc(game_data: ^GameData) {
    snake: Snake = game_data.snake
    for i := 0; i < len(snake.segments); i += 1 {
        draw.draw_rect_with_borders(
        cast(i32)snake.segments[i].pos.x * options.CELL_SIZE,
        cast(i32)snake.segments[i].pos.y * options.CELL_SIZE,
        options.CELL_SIZE,
        options.CELL_SIZE,
        game_data.game_settings.color_palette.snake,
        game_data.game_settings.color_palette.snake_border
        )
    }
}
