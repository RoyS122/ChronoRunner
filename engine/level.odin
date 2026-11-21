package engine
import rl"vendor:raylib"

Level :: struct {
	floor: f32,
	gravity: f32,
	camera: rl.Camera2D,

	player: Player,
	ennemies: [dynamic]Ennemy,

}
