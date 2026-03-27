/// @description Insert description here
// You can write your code in this editor
//For adventure girl sprite:
image_xscale = 0.0749 * 1.2;  // ≈ 0.0899
image_yscale = 0.0590 * 1.2;  // ≈ 0.0708
image_speed = 0;

vspd = 0;
grav = 0.5;
jump_strength = -10;

jump_count = 0;
max_jumps = 2;

global.meters = 0;
global.total_pixels_run = 0;

global.player_health = 5;
global.max_health = 5;

global.has_used_revival = false;
global.revival_prompt_active = false;

global.player_x = x;

/// obj_player – Create Event

// 1) Compute how far from your origin (y) to your bbox_bottom
var bottom_offset = bbox_bottom - y;

// 2) Calculate spawn position so the new respawn_point’s bbox_bottom
//    lines up with your bbox_bottom:
//      respawn_point.bbox_bottom = spawn_y + 32  (since its sprite is 32px high)
//      we want: spawn_y + 32 == y + bottom_offset
var spawn_x = x;
var spawn_y = y + bottom_offset - 32;

// 3) Create the initial respawn point at the player’s feet
var respawn_inst = instance_create_layer(spawn_x, spawn_y, "Instances", obj_invisible_respawn_point);

// 4) Remember it as the current target
global.current_respawn_target = respawn_inst;

// (Optional) mark that we’ve set our first spawn so highlight logic skips this one
global.first_spawn_set = true;


