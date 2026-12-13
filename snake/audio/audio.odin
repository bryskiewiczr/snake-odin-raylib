package audio

import rl "vendor:raylib"

GameAudio :: struct {
    eat_sound: rl.Sound,
    move_sound: rl.Sound,
    ui_accept: rl.Sound,
    ui_decline: rl.Sound,
    music: rl.Sound
}

init_audio :: proc() -> GameAudio {
    game_audio: GameAudio = {}
    load_sfx(&game_audio)
    return game_audio
}

load_sfx :: proc(game_audio: ^GameAudio) {
    game_audio.eat_sound = rl.LoadSound("assets/sfx/retro_eat_collect_01.wav")
}

unload_sfx :: proc(game_audio: ^GameAudio) {
    rl.UnloadSound(game_audio.eat_sound)
}
