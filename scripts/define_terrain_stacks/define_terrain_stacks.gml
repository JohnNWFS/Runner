// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function define_terrain_stacks() {
// === Stack 1: Grass at row 9 (very top)
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass
], 5);

// === Stack 2: Grass at row 8
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass, obj_placeholder
], 2);

//=== Stack 3: Grass at row 7
add_stack([
    obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder,
    obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder
], 5);

// === Stack 4: Grass at row 6
add_stack([
    obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder,
    obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder
], 4);

// === Stack 5: Grass at row 5
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_grass, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder
], 4);

// === Stack 6: Grass at row 4 (lowest)
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass,
    obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder
], 5);

// === Stack 7: Grass back at row 5
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_grass, obj_placeholder, obj_placeholder, obj_placeholder, obj_placeholder
], 7);

// === Stack 8: Grass back at row 6
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_grass, obj_placeholder, obj_placeholder, obj_placeholder
], 4);

// === Stack 9: Grass back at row 7
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass, obj_placeholder, obj_placeholder
], 5);

// === Stack 10: Grass back at row 8
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass, obj_placeholder
], 6);

// === Stack 11: Grass back at row 9 (top)
add_stack([
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1,
    obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_dirt1, obj_ground_grass
], 5);
//show_message("DONE")
  
}

