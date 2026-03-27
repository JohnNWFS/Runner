/// obj_heartbeat – Step Event (fully refactored with obj_surface & obj_hazard)

/// — DEBUG: Did we just start a rewind? ——
if (global.start_rewind) {
    //show_debug_message(">>> REWIND BLOCK ENTERED <<<");
}
if (global.use_fallback_rewind) {
    //show_debug_message(">>> USING FALLBACK <<<");
}






/// ===============
/// 2.0 Rewind-to-Respawn Handler
///    “Pull” world back to the last spawn point, then pause
/// ===============
if (global.start_rewind) {

    // 2.1 Hide the Quit button if present
    if (instance_exists(global.quit_button)) {
        with (global.quit_button) visible = false;
    }

    // 2.2 Freeze normal scrolling (only once)
    if (!global.is_paused) {
        global.is_paused = true;
        show_debug_message(">>> NOW PAUSED FOR REWIND <<<");
    }

    // 2.3 Fallback rewind if no valid spawn (designer forgot one)
    if (global.use_fallback_rewind) {
		show_debug_message(">>> ENTERING FALLBACK REWIND <<<");
        var fb = 3 * obj_heartbeat.tile_width;
        // shift all world layers right
        with (obj_surface)    x += fb;
        with (obj_hazard)     x += fb;
        with (obj_drawings)   x += fb;
        with (obj_placeholder)x += fb;

        // place player at a safe Y
        obj_player.y = global.current_respawn_target.y;

        // cleanup and resume immediately
        global.use_fallback_rewind = false;
        global.start_rewind        = false;
        global.is_paused           = false;
        game_resume();
        return;  // skip rest of this frame
    }

    // 2.4 Normal rewind toward current_respawn_target.x
    var at_target = (global.current_respawn_target.x >= obj_player.x);

    if (!at_target) {
        // 2.4.2 shift world toward spawn
        var _speed = 4;
        with (obj_surface)    x += _speed;
        with (obj_hazard)     x += _speed;
        with (obj_drawings)   x += _speed;
        with (obj_placeholder)x += _speed;
    }
    else {
        // 2.5 Arrived or passed: snap overshoot and drop player
		var overshoot = obj_player.x - global.current_respawn_target.x;
		show_debug_message(">>> APPARENTLY AT TARGET <<<" + string(overshoot));
		if (overshoot != 0) {
            with (obj_surface)    x += overshoot;
            with (obj_hazard)     x += overshoot;
            with (obj_drawings)   x += overshoot;
            with (obj_placeholder)x += overshoot;
        }

        // 2.5.3 Start the 3‑second knockback pause
        //show_debug_message("PAUSE set by REWIND‑TO‑RESPAWN");
        global.pause_after_knockback = true;  //TODO - only use if not flying knockback
        global.countdown_value       = 3;
        global.countdown_timer       = game_get_speed(gamespeed_fps);


        // 2.5.2 Align vertically at saved Y
		obj_player.vspd = 0;
        obj_player.y = global.rewinding_respawn_y + tile_height/2;// + (tile_height - sprite_get_height(obj_player.sprite_index));
        global.start_rewind = false;

        // DEBUG
        //show_debug_message(">>> DROPPED PLAYER HERE at X=" + string(global.current_respawn_target.x) + " <<<");


    }

    // 2.6 Done this frame
    return;
}

/// ===============
/// 1.0 Pause-After-Knockback Countdown
///     Handles the 3‑second freeze after grounded knockback or rewind
/// ===============
if (global.pause_after_knockback && global.countdown_value > 0) {
    global.countdown_timer -= 1;

	if (global.countdown_timer <= 0) {
        global.countdown_value -= 1;
        global.countdown_timer = game_get_speed(gamespeed_fps);
        if (global.countdown_value <= 0) {
            global.pause_after_knockback = false;
			
            game_resume();
        }
    }
    return;  // skip all other logic while paused
}

/// ===============
/// 3.4 — Airborne Knockback Runner
///     Multi‑frame world‑only “knockback” when hitting a hazard in mid‑air
/// ===============
if (global.air_knockback_active) {
    if (global.air_knockback_step < global.knockback_total) {
        var push_amt = 8;
        with (obj_surface)    x += push_amt;
        with (obj_hazard)     x += push_amt;
        with (obj_drawings)   x += push_amt;
        with (obj_placeholder)x += push_amt;
        global.air_knockback_step += 1;
    } else {
        // end air‑knockback; do not trigger any pause
        global.air_knockback_active = false;
    }
    return;  // consume frame during air‑knockback
}

/// ===============
/// 3.5 — Airborne‑Jump Knockback Trigger
///     Detect a hazard collision while NOT standing on a surface
/// ===============
if (!global.is_paused
 && !global.knockback_active
 && !global.pause_after_knockback
 && !global.air_knockback_active)
{
    // did we hit any hazard right at our origin?
    var hitHazard = place_meeting(obj_player.x, obj_player.y, obj_hazard);
    // are we truly in the air (no surface one pixel below)?
    var inAir = !place_meeting(obj_player.x, obj_player.y + 1, obj_surface);

    if (hitHazard && inAir) {
        // start multi‑frame world‑only knockback
        global.air_knockback_active = true;
        global.air_knockback_step   = 0;

        // apply damage & meter penalty
        global.meters         = max(global.meters - 4, 0);
        global.player_health -= 1;
        if (global.player_health <= 0) {
            game_restart();
        }

        return;  // skip grounded knockback this frame
    }
}

/// ===============
/// 3.0 — Grounded Knockback Trigger
///     Hit a surface or hazard while standing → full knockback + pause
/// ===============
var hit_solid =
      place_meeting(obj_player.x, obj_player.y, obj_hazard)
   || place_meeting(obj_player.x, obj_player.y, obj_surface);

if (!global.is_paused
 && !global.knockback_active
 && !global.pause_after_knockback
 && hit_solid)
{
    global.knockback_active    = true;
    global.knockback_step      = 0;
    obj_heartbeat.scroll_speed = 0;
    global.meters              = max(global.meters - 4, 0);
    global.player_health      -= 1;
    if (global.player_health <= 0) {
        game_restart();
    }
}

/// ===============
/// 4.0 — Grounded Knockback Animation & Collision‑Abort
///     Push world until clear or frames exhausted, then pause
/// ===============
if (global.knockback_active) {
    if (global.knockback_step < global.knockback_total) {
        var push_amt = 8;
        with (obj_surface)    x += push_amt;
        with (obj_hazard)     x += push_amt;
        with (obj_drawings)   x += push_amt;
        with (obj_placeholder)x += push_amt;

        // if we'd end up overlapping a floor/hazard, undo and pause
        if ( place_meeting(obj_player.x, obj_player.y, obj_surface)
          || place_meeting(obj_player.x, obj_player.y, obj_hazard) )
        {
            with (obj_surface)    x -= push_amt;
            with (obj_hazard)     x -= push_amt;
            with (obj_drawings)   x -= push_amt;
            with (obj_placeholder)x -= push_amt;

            global.knockback_active = false;
            
            // Check if there's a surface below the player
            if (check_surface_below_player()) {
                global.pause_after_knockback = true;
                global.countdown_value       = 3;
                global.countdown_timer       = game_get_speed(gamespeed_fps);
                obj_heartbeat.scroll_speed   = 0;
            } else {
                // No surface below, resume normal gameplay
                obj_heartbeat.scroll_speed   = 1;
            }
        }
        else {
            global.knockback_step += 1;
        }
    }
    else {
        global.knockback_active = false;
        
        // Check if there's a surface below the player
        if (check_surface_below_player()) {
            // There's a surface below, do the normal countdown pause
            global.pause_after_knockback = true;
            global.countdown_value       = 3;
            global.countdown_timer       = game_get_speed(gamespeed_fps);
            obj_heartbeat.scroll_speed   = 0;
        } else {
            // No surface below, just let the player fall naturally
            obj_heartbeat.scroll_speed   = 1;
        }
    }
    return;  // skip other logic during grounded knockback
}

/// ===============
/// 5.0 — Distance‑Driven Scrolling & Spawning
///     Scroll layers left, update meters, and spawn new stacks
/// ===============
if (!global.is_paused && !global.knockback_active && !global.start_rewind) {
    var dx = obj_heartbeat.scroll_speed;
    var tw = obj_heartbeat.tile_width;

    // 5.1 Scroll all world layers
    with (obj_surface)    { x -= dx; if (x < -3200) instance_destroy(); }
    with (obj_hazard)     { x -= dx; if (x < -3200) instance_destroy(); }
    with (obj_drawings)   { x -= dx; if (x < -3200) instance_destroy(); }
    with (obj_placeholder){ x -= dx; if (x < -3200) instance_destroy(); }

    // 5.2 Update meters based on tile_width
    global.total_pixels_run += dx;
    if (global.total_pixels_run >= tw) {
        global.meters += 1;
        global.total_pixels_run -= tw;
    }

    // 5.3 Accumulate for spawning
    if (!variable_global_exists("spawn_accum")) global.spawn_accum = 0;
    global.spawn_accum += dx;

    // 5.4 Spawn when a full tile has scrolled
    while (global.spawn_accum >= tw) {
        global.spawn_accum -= tw;

        // decide the next x based on last stack
        if (!variable_global_exists("last_stack_ids")) {
            global.last_stack_ids = [];
        }
        var base_x;
        if (array_length(global.last_stack_ids) == 10
         && instance_exists(global.last_stack_ids[0]))
        {
            base_x = global.last_stack_ids[0].x + tw;
        } else {
            base_x = room_width;
        }

        // create the next column of 10 instances
        var new_ids = [];
        var stack0  = get_stack_by_index(global.current_stack_index).stack;
        for (var i = 0; i < 10; i++) {
            var inst = instance_create_layer(
                base_x,
                spawner[i].y,
                "Instances",
                stack0[i]
            );
            new_ids[i] = inst;
        }
        global.last_stack_ids = new_ids;

        // rotate to the next stack when done
        global.active_stack.remaining -= 1;
        if (global.active_stack.remaining <= 0) {
            global.current_stack_index = (global.current_stack_index + 1)
                                      mod global.max_stack_index;
            global.active_stack = get_stack_by_index(global.current_stack_index);
        }
    }
}

/// ===============
/// 6.0 — Revival‑Prompt Spawning
///     If player falls off bottom, show revive prompt
/// ===============
if (obj_player.y > room_height + 64 && !global.revival_prompt_active) {
    global.revival_prompt_active = true;
    instance_create_layer(room_width/2, room_height/2, "Instances", obj_revival_prompt);
    global.is_paused = true;
    return;  // skip rest of this frame
}

