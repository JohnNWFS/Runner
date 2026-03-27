/// @description Insert description here
// You can write your code in this editor
/// obj_respawn_point – Step Event

// 0) Make sure there's a player in the room
if (!instance_exists(obj_player)) {
    exit; 
}

// 1) Test the vertical stripe defined by *this* respawn’s bbox_left→bbox_right
var hit = collision_rectangle(
    bbox_left,      // left side of this spawn’s box
    0,              // top of the room
    bbox_right,     // right side of this spawn’s box
    room_height,    // bottom of the room
    obj_player,     // we only care about collisions with the player
    true,           // use precise mask
    false           // don’t exclude self (irrelevant here)
);

// 2) If the player is in that stripe, update the global target:
if (hit != noone) {
    if (!global.first_spawn_set) {
        // the very first spawn we hit gets recorded but not “highlighted”
        global.current_respawn_target = id;
        global.first_spawn_set        = true;
    } else {
        // every subsequent spawn “locks on” and shows the V-burst
        global.current_respawn_target = id;
        highlight = true;
    }
}