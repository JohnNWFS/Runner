/// @description Insert description here
// You can write your code in this editor
// Init global scroll offset once (in Create or if block)
//if (!variable_global_exists("tile_offset_x")) {
//    global.tile_offset_x = 0;
//}

// Apply scrolling
//global.tile_offset_x -= scroll_speed;

/*// Adjust draw range: slightly past screen edges
var tiles_across = ceil(room_width / 32) + 20;

for (var _j = 0; _j < 6; _j++) {
    var _sprite = (_j mod 2 == 0) ? spr_ground1 : spr_ground2;

    for (var _i = 0; _i < tiles_across; _i++) {
        var draw_x = (_i * 32) + global.tile_offset_x;
        if (draw_x >= -320 && draw_x <= room_width + 64) {
            draw_sprite_ext(_sprite, 0, draw_x, room_height - ((_j + 1) * 32), 1, 1, 0, c_white, 1);
        }
    }
}
*/

draw_set_color(c_green);


//if (drawflag == 1)
{
	//draw_rectangle(spawner[0].x,spawner[0].y,spawner[0].x+tile_width,spawner[0].y+tile_height,0); 
	//var spotcheck = 100;
	//draw_text(spotcheck , spotcheck, current_second);
}
// Loop through all stacks
/*for (var s = 0; s < array_length(global.terrain_stacks); s++) {
    var stack_data = global.terrain_stacks[s];
    var stack = stack_data.stack;
    var repeats = stack_data.repeat_count;

    // Repeat each stack horizontally
    for (var r = 0; r < repeats; r++) {
        var col_x = start_x + ((s * repeats + r) * cell_w);

        // Stack is drawn vertically
        for (var i = 0; i < array_length(stack); i++) {
            var draw_char = (stack[i] == obj_placeholder) ? " " : ".";
            var draw_y = start_y + (i * cell_h);
            draw_text(col_x, draw_y, draw_char);
        }
    }
}
*/
/*
// === Debug Lines for Respawn Alignment ===
if (global.aligning_respawn) {
    // Green = player fixed x
    draw_set_color(c_lime);
    draw_line(global.player_x, 0, global.player_x, room_height);

    // Red = current respawn x
    with (obj_respawn_point) {
        draw_set_color(c_red);
        draw_line(x, 0, x, room_height);
    }
}
*/