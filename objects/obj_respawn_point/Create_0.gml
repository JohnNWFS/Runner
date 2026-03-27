/// @description Insert description here
// You can write your code in this editor
// obj_respawn_point Create Event

//sprite_index = spr_respawn_point; // Or any other terrain-themed icon
//visible = true; // Or true for debugging
/// obj_respawn_point – Create Event
highlight = false;                 // flag to trigger the burst
if (!variable_global_exists("first_spawn_set")) {
    global.first_spawn_set = false;// track whether we’ve ever assigned a spawn
}

/// obj_respawn_point – Step Event
// …your existing overlap/pass-by code… replace your assignments of
// global.current_respawn_target = id; with this block instead:

// e.g. inside your “if player overlaps” or “if player.x > x” tests:
if (!global.first_spawn_set) {
    // first one: just register, don’t highlight
    global.current_respawn_target = id;
    global.first_spawn_set        = true;
} else {
    // every subsequent: register + trigger highlight
    global.current_respawn_target = id;
    highlight = true;
}
