/// @description Insert description here
tile_width = 32;
global.spawn_accum = 0;
visible_cols = room_width / tile_width;
tile_height = 32;
dirt_rows = 3;

global.spawn_calibration = true; //remove this
global.spawn_multiplier = 1; //remove this
global.max_drop_check = room_height + 64;



// Where the next stack should appear (just offscreen at the right edge)
global.next_spawn_x = room_width;

// Reset your counter
global.stack_repeat_count = 0;
/// obj_heartbeat – Create Event
global.last_stack_ids = [];   // initialize our “previous-stack” array

global.total_pixels_scrolled   = 0;       // absolute distance run, in pixels
global.next_spawn_tile_index   = 1;       // “which tile number am I spawning next?”
global.current_stack_index     = 0;       
global.active_stack            = get_stack_by_index(0);
var tw                         = tile_width; 

scroll_speed =3;
default_scroll_speed = scroll_speed;

next_spawn_x = 0;
column_clear = true; 
drawflag = 0;
check_x1 = 0;
check_x2 = 0;
check_y1 = 0;
check_y2 = 0;
y_pos1 = 0;
x_pos1 = 0;
spawn_counter = tile_width;
stack_counter = 0;
last_spawned_id = noone;


global.start_rewind          = false;
global.use_fallback_rewind   = false;
global.has_used_revival      = false;

global.countdown_timer = 3;

global.buttons = [];

global.aligning_respawn = true;
global.current_respawn_target = noone;
global.player_x = 0;

global.restart_button = noone;
global.quit_button = noone;

global.is_paused = false;

global.air_knockback_active = false;

global.is_rewinding_to_respawn = false;
global.rewind_dx = 10;
global.rewind_target_x = -1;


global.knockback_active = false;
global.knockback_step = 0;
global.knockback_total = 8; // 8 * 4px = 32px total


global.knockback_active = false;
global.knockback_step = 0;
global.knockback_total = 8;

global.pause_after_knockback = false;
global.pause_timer = 0;
global.countdown_value = 0;

global.max_drop_check = room_height + 64;

global.max_stack_index = 12; // assuming you have stacks 0 and 1 defined

global.stack_spawned_count = 0;
global.stack_repeat_count = 0;
global.next_stack_index = 0;
global.active_stack = get_stack_by_index(global.next_stack_index);
//show_debug_message(global.active_stack);

//set up Spawner Stack 
spawner = []; // initialize array

var mid_x = (visible_cols) * tile_width;
var base_y = room_height - tile_width; // bottom row (index 9 will go here)

for (var i = 0; i < 10; i++) {
    var spawn_y = base_y - (i * tile_width); // stack upward
    var inst = instance_create_layer(mid_x, spawn_y, "Instances", obj_spawn);
    spawner[i] = inst;
	spawner[i].spawner_index = i;

}

// Determine how many columns fit before the first spawner
var first_spawner_x = spawner[0].x;
var max_cols = (first_spawner_x div tile_width); // stop one column before

// === Place dirt stacks ===
for (var _j = 0; _j < dirt_rows; _j++) {
    var use_sprite = (_j mod 2 == 0) ? spr_ground1 : spr_ground2;
    var y_pos = room_height - ((_j + 1) * tile_height);

    for (var _i = 0; _i <= max_cols; _i++) {
        var x_pos = _i * tile_width;
        var inst = instance_create_layer(x_pos, y_pos, "Instances", obj_ground_dirt1);
        inst.sprite_index = use_sprite;
    }
}

// === Place grass above dirt ===
var top_of_dirt = room_height - (dirt_rows * tile_height);
var grass_y = top_of_dirt - tile_height;

for (var _i = 0; _i <= max_cols; _i++) {
    var x_pos = _i * tile_width;
    instance_create_layer(x_pos, grass_y, "Instances", obj_ground_grass);
}



// Create spawner at column just offscreen
//instance_create_layer((visible_cols + 1) * tile_width, 0, "Instances", obj_spawn);


//global.terrain_stacks = [];
global.current_stack_index = 0;
global.stack_repeat_count = 0; // How many times current stack has been used

// === Define initial stack ===

var initial_stack = [

    obj_ground_dirt1, obj_ground_grass, obj_placeholder, obj_placeholder, obj_placeholder, 
	obj_placeholder, obj_ground_dirt1, obj_ground_dirt2, obj_placeholder, obj_placeholder
];

var stack_entry = {
    stack: initial_stack,
    repeat_count: 80
};


global.next_spawn_x        = room_width;
global.current_stack_index = 0;
global.active_stack        = get_stack_by_index(0);


//array_push(global.terrain_stacks, stack_entry);
//next_spawn_x = (visible_cols + 6) * tile_width;
//define_terrain_stacks();
