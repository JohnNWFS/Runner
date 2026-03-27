/// get_stack_by_index(index)
/// Returns one column of 10 “tiles” for the runner to scroll through.
/// We define 15 patterns (0–14), then cycle endlessly via index mod 15.
function get_stack_by_index(index) {
    switch (index) {
        // Long flat run
        case 0: case 1: case 2: case 3:
            return {
                stack: [
                    obj_ground_grass,  // y = 0
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder
                ],
                repeat_count: 10,
                remaining: 10
            };

        // Floating dirt (row 4)
        case 4: case 5:
            return {
                stack: [
                    obj_ground_grass,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_ground_dirt1,  // y = 4
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder
                ],
                repeat_count: 5,
                remaining: 5
            };

        // Flat run again
        case 6: case 7: case 8:
            return {
                stack: [
                    obj_ground_grass,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder
                ],
                repeat_count: 10,
                remaining: 10
            };

        // Another floating dirt block higher up
        case 9:
            return {
                stack: [
                    obj_ground_grass,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_ground_dirt1, // y = 9
                    obj_placeholder
                ],
                repeat_count: 4,
                remaining: 4
            };

        // Fallback
        default:
            return {
                stack: [
                    obj_ground_grass,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_ground_dirt1,  // y = 4
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder,
                    obj_placeholder
                ],
                repeat_count: 10,
                remaining: 10
            };
    }
}



/*
function get_stack_by_index(index) {
    // 1) Prepare an array of all patterns
    var patterns = array_create(15);

    //
    // Pattern 0: Initial Spawn Column
    //   [0]=dirt, [1]=grass, [8]=box, [9]=respawn, rest placeholders
    //
    var s0 = array_create(10, obj_placeholder);
    s0[0] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s0[1] = obj_ground_grass;
    s0[8] = obj_obstacle_box;
    s0[9] = obj_respawn_point;
    patterns[0] = { stack: s0, repeat_count: 1 };

    //
    // Pattern 1: Flat Ground
    //   two tiles of dirt+grass, then endless placeholders
    //
    var s1 = array_create(10, obj_placeholder);
    s1[0] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s1[1] = obj_ground_grass;
    patterns[1] = { stack: s1, repeat_count: 5 };

    //
    // Pattern 2: Small Gap (3 wide)
    //
    var s2 = array_create(10, obj_placeholder);
    patterns[2] = { stack: s2, repeat_count: 3 };

    //
    // Pattern 3: Single Obstacle (jump over)
    //   ground at bottom plus a box in the middle
    //
    var s3 = array_create(10, obj_placeholder);
    s3[0] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s3[1] = obj_ground_grass;
    s3[4] = obj_obstacle_box;
    patterns[3] = { stack: s3, repeat_count: 2 };

    //
    // Pattern 4: Small Hill (height=3)
    //
    var s4 = array_create(10, obj_placeholder);
    s4[0] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s4[1] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s4[2] = obj_ground_grass;
    patterns[4] = { stack: s4, repeat_count: 3 };

    //
    // Pattern 5: Medium Hill (height=5)
    //
    var s5 = array_create(10, obj_placeholder);
    for (var r = 0; r < 4; r++) {
        s5[r] = choose(obj_ground_dirt1, obj_ground_dirt2);
    }
    s5[4] = obj_ground_grass;
    patterns[5] = { stack: s5, repeat_count: 2 };

    //
    // Pattern 6: Double Gap (5 wide)
    //
    var s6 = array_create(10, obj_placeholder);
    patterns[6] = { stack: s6, repeat_count: 5 };

    //
    // Pattern 7: Tunnel (ceiling two tiles thick at top)
    //
    var s7 = array_create(10, obj_placeholder);
    s7[9] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s7[8] = choose(obj_ground_dirt1, obj_ground_dirt2);
    patterns[7] = { stack: s7, repeat_count: 2 };

    //
    // Pattern 8: Staircase Up  (5 steps)
    //
    var s8 = array_create(10, obj_placeholder);
    for (var step = 0; step < 5; step++) {
        if (step % 2 == 0) {
            s8[step] = choose(obj_ground_dirt1, obj_ground_dirt2);
        } else {
            s8[step] = obj_ground_grass;
        }
    }
    patterns[8] = { stack: s8, repeat_count: 2 };

    //
    // Pattern 9: Staircase Down (5 steps)
    //
    var s9 = array_create(10, obj_placeholder);
    for (var step = 0; step < 5; step++) {
        var row = 4 - step;
        if (step % 2 == 0) {
            s9[row] = obj_ground_grass;
        } else {
            s9[row] = choose(obj_ground_dirt1, obj_ground_dirt2);
        }
    }
    patterns[9] = { stack: s9, repeat_count: 2 };

    //
    // Pattern 10: Tall Plateau (height=10)
    //
    var s10 = array_create(10, obj_placeholder);
    for (var r = 0; r < 9; r++) {
        s10[r] = choose(obj_ground_dirt1, obj_ground_dirt2);
    }
    s10[9] = obj_ground_grass;
    patterns[10] = { stack: s10, repeat_count: 1 };

    //
    // Pattern 11: Down‑Slope (height=7)
    //
    var s11 = array_create(10, obj_placeholder);
    for (var r = 0; r < 6; r++) {
        s11[r] = choose(obj_ground_dirt1, obj_ground_dirt2);
    }
    s11[6] = obj_ground_grass;
    patterns[11] = { stack: s11, repeat_count: 3 };

    //
    // Pattern 12: Mid Gap + Grass “island”
    //
    var s12 = array_create(10, obj_placeholder);
    s12[4] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s12[5] = obj_ground_grass;
    patterns[12] = { stack: s12, repeat_count: 2 };

    //
    // Pattern 13: Obstacle Wall (full-height barrier)
    //
    var s13 = array_create(10, obj_obstacle_box);
    patterns[13] = { stack: s13, repeat_count: 2 };

    //
    // Pattern 14: Gentle Slope Up‑Down
    //
    var s14 = array_create(10, obj_placeholder);
    // slope up 3, plateau 2, slope down 3
    for (var r = 0; r < 3; r++) s14[r] = choose(obj_ground_dirt1, obj_ground_dirt2);
    s14[3] = obj_ground_grass;
    s14[4] = obj_ground_grass;
    for (var r = 5; r < 8; r++) s14[r] = choose(obj_ground_dirt1, obj_ground_dirt2);
    patterns[14] = { stack: s14, repeat_count: 3 };

    // 2) Cycle through patterns endlessly
    var choice = index mod array_length(patterns);
    var pat    = patterns[choice];

    // 3) Return with a fresh 'remaining' count
    return {
        stack:        pat.stack,
        repeat_count: pat.repeat_count,
        remaining:    pat.repeat_count
    };
}

/*function get_stack_by_index(index) {
    // 0) Define the repeat‑counts array once
    var repeatOptions = [4, 5, 6, 7, 8, 9, 10, 11, 12, 14];

    // 1) Build patterns
    var patterns = array_create(12);

    // Case 0: spawn column
    {
        var s = array_create(10, obj_placeholder);
        s[0] = choose(obj_ground_dirt1, obj_ground_dirt2);
        s[1] = obj_ground_grass;
        s[8] = obj_obstacle_box;
        s[9] = obj_respawn_point;
        patterns[0] = { stack: s, repeat_count: 1 };
    }

    // Case 1: pure gap
    {
        var s = array_create(10, obj_placeholder);
        patterns[1] = { stack: s, repeat_count: 2 };
    }

    // Cases 2–11: heights 1→10
    for (var i = 2; i <= 11; i++) {
        var H = i - 1;  // height in tiles
        var s = array_create(10, obj_placeholder);

        // fill dirt rows with random variant
        for (var row = 0; row < H - 1; row++) {
            s[row] = choose(obj_ground_dirt1, obj_ground_dirt2);
        }
        // grass cap
        if (H >= 1) s[H - 1] = obj_ground_grass;

        // pick repeat count from our array
        var repeats = repeatOptions[H - 1];
        patterns[i] = { stack: s, repeat_count: repeats };
    }

    // 2) Cycle through patterns
    var choice = index mod array_length(patterns);
    var pat    = patterns[choice];

    // 3) Return with remaining initialized
    return {
        stack:        pat.stack,
        repeat_count: pat.repeat_count,
        remaining:    pat.repeat_count
    };
}


/*
	function get_stack_by_index(index) {
    // Determine “ground height” H for this case
    var H;
    switch (index) {
        case  0: H = 1;  break;
        case  1: H = 2;  break;
        case  2: H = 3;  break;
        case  3: H = 4;  break;
        case  4: H = 5;  break;
        case  5: H = 6;  break;
        case  6: H = 7;  break;
        case  7: H = 8;  break;
        case  8: H = 9;  break;
        case  9: H = 10; break;
        case 10: H = 10; break; // “peak” case
        case 11: H = 9;  break; // one‐step‑down slope
        default: H = 1;  break; // fallback to 1‑high
    }

    // Build the 10‐deep column
    var stack = [];
    for (var row = 0; row < 10; row++) {
        if (row < H - 1) {
            // below the grass: dirt
            stack[row] = obj_ground_dirt1;
        }
        else if (row == H - 1) {
            // the top of the ground: grass
            stack[row] = obj_ground_grass;
        }
        else {
            // above the ground: placeholders
            stack[row] = obj_placeholder;
        }
    }

    return {
        stack:        stack,
        repeat_count: 10,
        remaining:    010
    };
}
	
	
/*	
    switch (index) {
        case 0:
		//	show_message("0");
            return {
                stack: [
                    obj_ground_grass,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
					],
                repeat_count: 5,
                remaining: 5
            };
        case 1:
		//show_message("empty");
            return {
				                stack: [
                   obj_ground_grass,obj_respawn_point, obj_placeholder,
				   obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                    
                ],
                repeat_count: 1,
                remaining: 1
            };
			
        case 2:
			//show_message("2");
            return {
                stack: [
          obj_ground_grass, obj_placeholder,obj_placeholder,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 10,
                remaining: 10
            };
			
			        case 3:
            return {
                stack: [
          obj_placeholder, obj_placeholder,obj_placeholder,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 4,
                remaining: 4
            };

		        case 4:
            return {
                stack: [
                    obj_ground_dirt1, 
				    obj_ground_grass, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder, 
					obj_placeholder,obj_placeholder
                ],
                repeat_count: 2,
                remaining: 2
            };

		case 5:
		return {
                stack: [
                    obj_ground_dirt1, obj_ground_dirt1,obj_ground_grass,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 8,
                remaining: 8		
		};
		
		case 6:
		return {
                stack: [
                    obj_placeholder, obj_placeholder,obj_placeholder,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 3,
                remaining: 3		
		};
		
		
		case 7:
		return {
                stack: [
                    obj_ground_dirt1, obj_ground_dirt1,obj_ground_grass,
				    obj_placeholder, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 20,
                remaining: 20		
		};

		case 8:
		return {
                stack: [
                    obj_ground_dirt1, obj_ground_dirt1,obj_ground_dirt2,
				    obj_ground_grass, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder
                ],
                repeat_count: 20,
                remaining: 20		
		};
		


		
        default:
            return {
                stack: [
                    obj_ground_grass, obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder, obj_placeholder,
                    obj_placeholder
                ],
                repeat_count: 9999,
                remaining: 9999
            };
    }
}
*/