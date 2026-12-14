package engine
import "core:fmt"
import rl"vendor:raylib"

Tilemap :: struct {
	atlas: ^Atlas,
	autoscroll_speed: [2]f32,
	loop: bool,
	position: [2]f32,
	offset: [2]f32,
	tilesize: [2]i32,
	mapsize: [2]i32,
	tiles:	[][]i32,
}

DrawTM :: proc (gs: ^GlobalGameState, t: ^Tilemap) {

	ts_size: [2]i32 = {t.atlas.texture.width, t.atlas.texture.height} / t.tilesize

	for _, ty in t.tiles {
		for  ind, tx in t.tiles[ty] {
			if ind == -1{
				continue;
			}
			tilepos := ([2]i32)([2]int{tx, ty})
			rl.DrawTextureRec(
			t.atlas.texture,
			{
				f32(ind % ts_size.x * t.tilesize.x),
				f32(ind / ts_size.x * t.tilesize.y),
				f32(t.tilesize.x),
				f32(t.tilesize.y)
			},
			t.position + ([2]f32)(tilepos * t.tilesize),
			rl.WHITE
			)
		}
	}


}




Props :: struct {
	atlas: ^Atlas,
	anim_state: AnimState,
	pos: [2]f32,
}
