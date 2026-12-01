package engine

import "core:math/rand"
import rl"vendor:raylib"

MAX_RELATIVE_WAIT : f32 :  5

Spawn :: struct {
	timing: f32,
	etype: u8,
}

Level :: struct {
	floor: f32,
	gravity: f32,
	camera: rl.Camera2D,
	running: bool,

	max_added_per_round: u16,
	round: u16,
	round_duration: f32,
	round_clock: f32,


	targeted_level_duration: f32,

	bestiary: []EnnemyKind,
	spawns: [dynamic]Spawn,

	player: Player,
	ennemies: [dynamic]Ennemy,

}


StartRound :: proc (l: ^Level) {
	l.round += 1;
	for i in 0..< rand.uint_max(uint(l.max_added_per_round)) {
		AddRandomEnnemy(l);
	}
	l.round_clock = 0;
	l.running = true;
}

AddRandomEnnemy :: proc ( l: ^Level) {
	if len(l.bestiary) < 1 do return

	s := Spawn {};
	s.etype = u8(rand.uint_max(len(l.bestiary)))
	max: f32 = l.targeted_level_duration;
	if (l.round_duration < l.targeted_level_duration - MAX_RELATIVE_WAIT) {
		max = l.round_duration + MAX_RELATIVE_WAIT;
	}

	min: f32 = 0;
	if (l.round_duration <  l.targeted_level_duration - MAX_RELATIVE_WAIT){
		min = l.round_duration;
	}

	s.timing = rand.float32_range(min, max);

	append(&l.spawns, s);
	l.round_duration = s.timing;
}
