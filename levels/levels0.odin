package levels

import "core:math/rand"
import e"../engine"
import "core:fmt"

InitLevel0 :: proc (gs: ^e.GlobalGameState) -> (l: e.Level) {
	l.gravity = 1800
	l.player = e.PlayerInit(&gs.atlas["player"])

	l.floor = f32(gs.window_size.y)* 0.3
	l.player.position = {f32(gs.window_size.x / 2),  l.floor - e.GetPlayerSpriteSize(&l.player).y}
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

	l.tilemap = InitMap(&gs.atlas["W1"], {30, 20})
	l.tilemap.position = {300, l.floor - f32(6 * l.tilemap.tilesize.y) - 10}
	return
}


@(private)
InitMap :: proc (atlas: ^e.Atlas, mapsize: [2]i32) -> (t: e.Tilemap) {
	floor_y := 6;

	deepdirt_range: [2]i32 = {10, 12};
	middirt_range: [2]i32 = {5, 7};
	surfacedirt_range: [2]i32 = {0, 2};
	t.atlas = atlas
 	t.mapsize = mapsize;
  	t.tilesize = {32, 32};
	t.tiles = make([][]i32, mapsize.y)
	for _, y in t.tiles {
		t.tiles[y] = make([]i32, mapsize.x);
		if(floor_y > y) {
			for _, s in t.tiles[y] {
				t.tiles[y][s] = -1;
			}
			continue;
		}

		if (floor_y + 1 < y) {
			for _, s in t.tiles[y] {
				t.tiles[y][s] = rand.int32_range(deepdirt_range.x, deepdirt_range.y);
			}
			continue;
		}

		if (floor_y + 1 == y) {
			for _, s in t.tiles[y] {
				t.tiles[y][s] = rand.int32_range(middirt_range.x, middirt_range.y);
			}
			continue;
		}

		if (floor_y == y) {
			fmt.println("y: ", y)
			for _, s in t.tiles[y] {
				t.tiles[y][s] = rand.int32_range(surfacedirt_range.x, surfacedirt_range.y);
			}
		}

	}
	return;
}
