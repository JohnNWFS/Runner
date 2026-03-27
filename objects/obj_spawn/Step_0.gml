// === Prep ===
/*
var stack_list = global.terrain_stacks;
var current_index = global.current_stack_index;
var stack_data = stack_list[current_index];

var obj_to_place = stack_data.stack[spawner_index];
var spawn_x = x;
var spawn_y = y;

// === Check for open space to left before spawning ===
// Use obj_drawings as the base parent of anything terrain-like
if (!instance_position(spawn_x, spawn_y, obj_drawings)) {

    // === Place object if it's not a placeholder ===
    if (obj_to_place != obj_placeholder) {
        instance_create_layer(spawn_x, spawn_y, "Instances", obj_to_place);
    }

    // === Only the topmost spawner controls stack repeat logic ===
    if (spawner_index == 0) {
        global.stack_repeat_count++;

        if (global.stack_repeat_count >= stack_data.repeat_count) {
            global.stack_repeat_count = 0;
            global.current_stack_index++;

            // Clamp to last valid stack index if at end
            if (global.current_stack_index >= array_length(stack_list)) {
                global.current_stack_index = array_length(stack_list) - 1;
            }
        }
    }

    // === Move to the next column to the right ===
   // x += 32;
}
*/