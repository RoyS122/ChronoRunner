package engine
import rl"vendor:raylib"
import "core:fmt"

GameUpdate :: proc (gs: ^GlobalGameState) {

	if(gs.currentlevel.running == false) {
		if (rl.IsKeyPressed(.SPACE)) {
			StartRound(&gs.currentlevel);
		}
		return;
	};

	gs.currentlevel.round_clock += gs.dt;
	if (gs.currentlevel.nextspawns < len(gs.currentlevel.spawns)) {
		if(gs.currentlevel.round_clock >= gs.currentlevel.spawns[gs.currentlevel.nextspawns].timing) {
			switch(gs.currentlevel.spawns[gs.currentlevel.nextspawns].etype) {
				case .ZombieRunner: {
					nEnn: Ennemy = EnnemyInit(&gs.atlas["zombie"]);
					nEnn.position = {f32(gs.window_size.x) + GetEnnemySize(&nEnn).x , gs.currentlevel.floor - GetEnnemySize(&nEnn).y}
					fmt.println(nEnn.position)
					append(&gs.currentlevel.ennemies, nEnn);
				}
			}
			gs.currentlevel.nextspawns += 1;
		};
	}else{
		if (len(gs.currentlevel.ennemies) == 0) {
			gs.currentlevel.endround_countdown -= gs.dt;

			if (gs.currentlevel.endround_countdown <= 0) {
				gs.currentlevel.running = false
				for _, ind in gs.currentlevel.tilemaps {
					ResetTM(&gs.currentlevel.tilemaps[ind]);
				}
			}
		}
	};

	for _, ind in gs.currentlevel.tilemaps {
		UpdateTM(gs, &gs.currentlevel.tilemaps[ind]);
	}

	PlayerUpdate(gs, &gs.currentlevel.player);


	for _, i in gs.currentlevel.ennemies {
		EnnemyUpdate(gs, &gs.currentlevel.ennemies[i]);
	}
	#reverse for _, i in gs.currentlevel.ennemies {
		if  gs.currentlevel.ennemies[i].tokill {
			unordered_remove(&gs.currentlevel.ennemies, i)
		}
	}

};


GameDraw :: proc (gs: ^GlobalGameState) {


	rl.BeginMode2D(gs.currentlevel.camera);
	for _, ind in gs.currentlevel.tilemaps {
		DrawTM(gs, &gs.currentlevel.tilemaps[ind]);
	}

	PlayerDraw(gs, &gs.currentlevel.player);
	for _, i in gs.currentlevel.ennemies {
		EnnemyDraw(gs, &gs.currentlevel.ennemies[i]);
	}
	rl.EndMode2D();

	if(gs.currentlevel.running) {
		clock := fmt.ctprintf("Time : %f", gs.currentlevel.round_clock);
	// 	if (len(gs.currentlevel.ennemies) > 0) {
	// 	// ennemies := fmt.ctprintf("Ennemies : %d", gs.currentlevel.ennemies[0].position);
	// // rl.DrawText(ennemies, 300, 200, 40, rl.GREEN);
	// 	}
		rl.DrawText(clock, 1000, 15, 20, rl.DARKGREEN);

	};

};
