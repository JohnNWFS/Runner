/// 6.0 Tile-draw scaled foreground
var count = ceil(room_width / tile_w) + 1;
for (var i = 0; i < count; i++) {
    draw_sprite_ext(
        spr, 0,
        i * tile_w - offset_f,
        y_pos,
        scale_f, scale_f,
        0, c_white, 1
    );
}

{
	//draw_rectangle(spawner[0].x,spawner[0].y,spawner[0].x+tile_width,spawner[0].y+tile_height,0); 
	// spotcheck = 100;
	//draw_text(spotcheck , spotcheck, current_second);
}