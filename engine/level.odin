package engine
import rl"vendor:raylib"

Spawn::struct {
	wait: f32,
	etype: u8,
}

Level :: struct {
	floor: f32,
	gravity: f32,
	camera: rl.Camera2D,

	levelduration: f32,
	spawns: []Spawn,

	player: Player,
	ennemies: [dynamic]Ennemy,

}
