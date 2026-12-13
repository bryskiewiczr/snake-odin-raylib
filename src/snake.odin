package snake

import rl "vendor:raylib"

START_LENGTH : int : 3
START_POSITION : rl.Vector2 : {20, 20}

Direction :: enum {
    Left,
    Right,
    Up,
    Down,
}

Direction_Vectors := [Direction]rl.Vector2 {
    .Left =     rl.Vector2{-1, 0},
    .Right =    rl.Vector2{1, 0},
    .Up =       rl.Vector2{0, -1},
    .Down =     rl.Vector2{0, 1},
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
    snake: Snake = {}
    snake.current_direction = Direction.Right
    snake.next_direction = Direction.Right

    for i: int = 0; i < START_LENGTH; i+= 1 {
        x: f32 = (START_POSITION.x - cast(f32)i) * CELL_SIZE
        y: f32 = START_POSITION.y * CELL_SIZE
        append(&snake.segments,
            SnakeSegment{{x, y}}
        )
    }
    return snake
}

destroy_snake :: proc(snake: ^Snake) {

}

reset_snake :: proc(snake: ^Snake) -> Snake {
    destroy_snake(snake)
    new_snake: Snake = init_snake()
    return new_snake
}

draw_snake :: proc(snake: ^Snake) {
    for i := 0; i < len(snake.segments); i += 1 {
        rl.DrawRectangle(
        cast(i32)snake.segments[i].pos.x,
        cast(i32)snake.segments[i].pos.y,
        CELL_SIZE,
        CELL_SIZE,
        rl.GREEN
        )

        rl.DrawRectangleLines(
            cast(i32)snake.segments[i].pos.x,
            cast(i32)snake.segments[i].pos.y,
            CELL_SIZE,
            CELL_SIZE,
            rl.BLACK
        )
    }
}
