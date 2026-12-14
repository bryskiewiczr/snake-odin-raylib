package game

import rl "vendor:raylib"
import "core:math/rand"
import "../draw"
import "../options"

Food :: struct {
    pos: rl.Vector2,
    color: rl.Color
}

get_food_pos :: proc() -> rl.Vector2 {
    x: int = rand.int_range(0, options.WINDOW_WIDTH / options.CELL_SIZE)
    y: int = rand.int_range(0, options.WINDOW_HEIGHT / options.CELL_SIZE)
    return {cast(f32)x, cast(f32)y}
}

init_food :: proc() -> Food {
    food: Food = {}
    food.pos = get_food_pos()
//    food.color = rl.MAROON
    return food
}

move_food :: proc(food: ^Food, snake: ^Snake) {
    for {
        is_valid: bool = true
        new_pos: rl.Vector2 = get_food_pos()

        // If the new position is the same as old
        if rl.Vector2Equals(new_pos, food.pos) {
            is_valid = false    // unnecessary but verbose
            continue
        }

        // If the food spawns inside the snake
        for i := 0; i < len(snake.segments) ; i += 1 {
            if rl.Vector2Equals(new_pos, snake.segments[i].pos) {
                is_valid = false
                break
            }
        }

        if is_valid {
            food.pos = new_pos
            return
        }
    }

}

draw_food :: proc(game_data: ^GameData) {
    food: Food = game_data.food
    draw.draw_rect_with_borders(
    cast(i32)food.pos.x * options.CELL_SIZE,
    cast(i32)food.pos.y * options.CELL_SIZE,
    options.CELL_SIZE,
    options.CELL_SIZE,
    game_data.game_settings.color_palette.food,
    game_data.game_settings.color_palette.food_border
    )
}

