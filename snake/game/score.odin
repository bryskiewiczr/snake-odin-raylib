package game

import rl "vendor:raylib"
import "core:fmt"

Score :: struct {
    score_val: int,
    score_str: cstring
}

init_score :: proc() -> Score {
    score: Score = {0, "Score: 0"}
    return score
}

reset_score :: proc(game_data: ^GameData) {
    game_data.score.score_str = "Score: 0"
    game_data.score.score_val = 0
}

add_score :: proc(game_data: ^GameData) {
    game_data.score.score_val += 10
    game_data.score.score_str = fmt.ctprintf("Score: %d", game_data.score.score_val)
}

draw_score :: proc(game_data: ^GameData) {
    score: Score = game_data.score
    rl.DrawText(
        score.score_str,
        10, 10,
        36,
        game_data.game_settings.color_palette.ui_text
    )
}
