// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function game_resume() {
    global.pause_after_knockback = false;
    global.knockback_active = false;
    global.is_paused = false;

    // Reset countdown
    global.countdown_value = 0;
    global.pause_timer = 0;

    // Resume scrolling
    obj_heartbeat.scroll_speed =  obj_heartbeat.default_scroll_speed;

    // Set revival flag
   // global.has_used_revival = true;

    // Clean up global.buttons (assuming you used obj_button for both)
	// Safe removal of button entries by index
	// Only run if the global var exists and points to a valid instance
	if ( variable_global_exists("restart_button")
	  && instance_exists(global.restart_button) )
	{
	    var idx = global.restart_button;
	    // (Optional) also bounds-check your global.buttons array
	    if (idx >= 0 && idx < array_length(global.buttons)) {
	        global.buttons[idx] = undefined;
	    }
	}

	// Only run if global.quit_button exists, is a live instance, and is within the global.buttons array
	if ( variable_global_exists("quit_button")
	  && instance_exists(global.quit_button)
	  && global.quit_button >= 0
	  && global.quit_button < array_length(global.buttons) )
	{
	    global.buttons[ global.quit_button ] = undefined;
	}
	}

	