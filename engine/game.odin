package engine
import rl"vendor:raylib"
GameUpdate :: proc (gs: ^GlobalGameState) {



	PlayerUpdate(gs, &gs.currentlevel.player);
};


GameDraw :: proc (gs: ^GlobalGameState) {
	rl.BeginMode2D(gs.currentlevel.camera)

	PlayerDraw(gs, &gs.currentlevel.player)
	rl.EndMode2D()

};
