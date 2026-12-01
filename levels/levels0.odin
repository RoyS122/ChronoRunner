package levels

import e"../engine"

InitLevel0 :: proc (gs: ^e.GlobalGameState) -> (l: e.Level) {
	l.gravity = 1800
	l.player = e.PlayerInit(&gs.atlas["player"])
	l.player.position = {f32(gs.window_size.x / 2), f32(200)}
	l.floor = f32(gs.window_size.y)* 0.3
	l.camera = {
		offset = { f32(gs.window_size.x) / 4.0 , f32(gs.window_size.y) * 0.7},
		zoom = 2.0,
		rotation = 0,
		target = {l.player.position.x, l.floor - e.GetPlayerSpriteSize(&l.player).y}
	}
	l.targeted_level_duration = 20
	l.round = 0;
	l.max_added_per_round = 2;
	l.bestiary = {.ZombieRunner};

	return
}
