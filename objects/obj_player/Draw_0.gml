/// @description Insert description here
// You can write your code in this editor
// 1. Draw the player sprite normally
draw_self();

// 2. Optional: set outline color
draw_set_color(c_red); // Use any color for the hitbox box

// 3. Draw bounding box outline (based on collision mask)
draw_rectangle(
    bbox_left,
    bbox_top,
    bbox_right,
    bbox_bottom,
    true  // false = outline only (not filled)
);
/*
    if (instance_exists(nearest)) {
 
	//var test = string(global.air_knockback_active);
       // draw_text(100, 100, y); // 'x' and 'y' here refer to obj_player
 /*
 }
}

*/

//draw_set_alpha(0.5);
//draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//draw_set_alpha(1);
