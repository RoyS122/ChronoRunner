package engine

import rl"vendor:raylib"

EnnemyKind :: enum u8 {
	ZombieRunner,

}


Ennemy :: struct {
	atlas: ^Atlas,
	anim_state: AnimState,

	kind: EnnemyKind,

	position: [2]f32,
	velocity: [2]f32,

	grounded: bool,
};


EnnemyInit :: proc(a: ^Atlas) -> (e: Ennemy){
	e.atlas = a;
	e.anim_state.name = "run";

	return
};

EnnemyDraw :: proc(gs: ^GlobalGameState, e: ^Ennemy) {
	anim: Animation = e.atlas.anims[e.anim_state.name]

	rl.DrawTextureRec(
	e.atlas.texture,
	{
		anim.start_pos.x + f32(e.anim_state.frame) * anim.frame_size.x,
		anim.start_pos.y,
		anim.frame_size.x,
		anim.frame_size.y
	},
	e.position,
	rl.WHITE
	)

	e.anim_state.timer += gs.dt;
	if (e.anim_state.timer >= anim.frame_duration) {
		e.anim_state.frame = (e.anim_state.frame + 1) % anim.frame_count;
		e.anim_state.timer -= anim.frame_duration;
	}
};

GetEnnemySize :: proc (e: ^Ennemy) -> [2]f32{
	return e.atlas.anims[e.anim_state.name].frame_size
}
