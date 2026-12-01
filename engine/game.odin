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

	PlayerUpdate(gs, &gs.currentlevel.player);


};


GameDraw :: proc (gs: ^GlobalGameState) {

	rl.BeginMode2D(gs.currentlevel.camera);
	PlayerDraw(gs, &gs.currentlevel.player);
	rl.EndMode2D();

	if(gs.currentlevel.running) {
		clock := fmt.ctprintf("Time : %d", gs.currentlevel.round_clock);
		rl.DrawText(clock, 300, 100, 10, rl.GREEN);
	};

};
