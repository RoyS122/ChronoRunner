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


	tilesize: [2]i32 = {32, 32}

	l.tilemaps = InitMap(&gs.atlas["W1"], {i32(30 * l.player.nominal_speed * f32(tilesize.x)) , 12})

	l.tilemaps[0].position = {300, l.floor - f32(8 * l.tilemaps[0].tilesize.y) - 10}
	l.tilemaps[0].autoscroll_speed = {-1 * (l.player.nominal_speed * 0.25), 0};
	l.tilemaps[1].position = {300, l.floor - f32(8 * l.tilemaps[1].tilesize.y) - 10}
	l.tilemaps[1].autoscroll_speed = {-1 * l.player.nominal_speed, 0}
	return
}


@(private)
InitMap :: proc (atlas: ^e.Atlas, mapsize: [2]i32) -> (tms: []e.Tilemap) {

	background_size_factor: i32 = 3;

	tground: e.Tilemap = {}
	tbackground: e.Tilemap = {}

	floor_y := 8;

	midsky := 4

	skylow_range: [2]i32 = {13, 14};
	skyhigh_range: [2]i32 = {16, 17};
	sky_transition_range: [2]i32 = {14, 16};

	deepdirt_range: [2]i32 = {4, 6};
	middirt_range: [2]i32 = {2, 4};
	surfacedirt_range: [2]i32 = {0, 2};

	tground.atlas = atlas
	tbackground.atlas = atlas

	tground.mapsize = mapsize;
	tbackground.mapsize = {mapsize.x / background_size_factor, mapsize.y};

	tground.tilesize = {32, 32};
	tbackground.tilesize = {32, 32};

	tbackground.tiles = make([][]i32, tbackground.mapsize.y)
	for _, y in tbackground.tiles {
		tbackground.tiles[y] = make([]i32, tbackground.mapsize.x);
		if(midsky > y) {
			for _, s in tbackground.tiles[y] {
				tbackground.tiles[y][s] = rand.int32_range(skyhigh_range.x, skyhigh_range.y);
			}
			continue;
		}
		if(midsky == y) {
			for _, s in tbackground.tiles[y] {
				tbackground.tiles[y][s] = rand.int32_range(sky_transition_range.x, sky_transition_range.y);
			}
			continue;
		}
		if(midsky < y) {
			for _, s in tbackground.tiles[y] {
				tbackground.tiles[y][s] = rand.int32_range(skylow_range.x, skylow_range.y);
			}
			continue;
		}
		break;
	}


	tground.tiles = make([][]i32, tground.mapsize.y)
	for _, y in tground.tiles {
		tground.tiles[y] = make([]i32, tground.mapsize.x);
		if(floor_y > y) {
			for _, s in tground.tiles[y] {
				tground.tiles[y][s] = -1;
			}
			continue;
		}

		if (floor_y + 1 < y) {
			for _, s in tground.tiles[y] {
				tground.tiles[y][s] = rand.int32_range(deepdirt_range.x, deepdirt_range.y);
			}
			continue;
		}

		if (floor_y + 1 == y) {
			for _, s in tground.tiles[y] {
				tground.tiles[y][s] = rand.int32_range(middirt_range.x, middirt_range.y);
			}
			continue;
		}

		if (floor_y == y) {
			fmt.println("y: ", y)
			for _, s in tground.tiles[y] {
				tground.tiles[y][s] = rand.int32_range(surfacedirt_range.x, surfacedirt_range.y);
			}
		}

	}

	tms = make([]e.Tilemap, 2)
	tms[0] = tbackground
	tms[1] = tground
	return;

}
