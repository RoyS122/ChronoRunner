package engine

import rl"vendor:raylib"
import "core:fmt"

JUMPBUFFER : f32 : 0.18;

Player :: struct {
	atlas: ^Atlas,
	anim_state: AnimState,

	position: [2]f32,
	velocity: [2]f32,

	grounded: bool,
	jumpbuff: f32,
	jumpstrength: f32,
};

PlayerInit :: proc(a: ^Atlas) -> (p: Player){
	p.atlas = a;
	p.anim_state.name = "run";
	p.jumpstrength = 700;
	return
};

PlayerUpdate:: proc(gs: ^GlobalGameState, p: ^Player) {


	if(gs.currentlevel.floor > p.position.y + p.atlas.anims[p.anim_state.name].frame_size.y) {
		p.velocity.y += gs.currentlevel.gravity * gs.dt;
		p.grounded = false

	}else{
		p.position.y = gs.currentlevel.floor - p.atlas.anims[p.anim_state.name].frame_size.y;
		p.velocity.y = 0;
		p.grounded = true
	}

	if rl.IsKeyPressed(.SPACE) {
		if(gs.currentlevel.running == false) {
			gs.currentlevel.running = true;
		}

		if (p.grounded) {
			p.velocity.y -= p.jumpstrength;
		}else{
			p.jumpbuff = JUMPBUFFER;
		};
	}

	if ( p.jumpbuff > 0) {
		if(p.grounded) {
			p.velocity.y -= p.jumpstrength;
		}
		p.jumpbuff -= gs.dt;
	};


	p.position += p.velocity * gs.dt;

};

PlayerDraw :: proc(gs: ^GlobalGameState, p: ^Player) {
	anim: Animation = p.atlas.anims[p.anim_state.name]

	rl.DrawTextureRec(
	p.atlas.texture,
	{
		anim.start_pos.x + f32(p.anim_state.frame) * anim.frame_size.x,
		anim.start_pos.y,
		anim.frame_size.x,
		anim.frame_size.y
	},
	p.position,
	rl.WHITE
	)

	p.anim_state.timer += gs.dt;
	if (p.anim_state.timer >= anim.frame_duration) {
		p.anim_state.frame = (p.anim_state.frame + 1) % anim.frame_count;
		p.anim_state.timer -= anim.frame_duration;
	}
};

GetPlayerSpriteSize :: proc (p: ^Player) -> [2]f32{
	return p.atlas.anims[p.anim_state.name].frame_size
}
