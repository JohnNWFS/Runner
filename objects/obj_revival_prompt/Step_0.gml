/// obj_revival_prompt – Step Event (Offload rewind to obj_heartbeat)

 // Restart button pressed?
 if (button_pressed(global.restart_button)) {
    // 1.0 Disable further prompts
     global.has_used_revival      = true;
     global.revival_prompt_active = false;
     global.has_used_revival = true;

     // 2) Record rewind parameters for obj_heartbeat
     if (instance_exists(obj_respawn_point)) {
        global.player_x            = obj_player.x;
        global.rewind_target_x     = obj_respawn_point.x;
        // 2.1 Target the respawn point’s X
        global.player_x            = obj_respawn_point.x;
         global.rewinding_respawn_y = global.current_respawn_target.y - obj_heartbeat.tile_width;
		 show_debug_message("FOUND SPAWN");
     } else {
         // if no respawn point, mark fallback
         show_debug_message("USED FALLBACK");
		 global.use_fallback_rewind = true;
     }
     global.start_rewind = true;

     // 3) Clean up prompt + buttons
    // for (var i = 0; i < array_length(global.buttons); i++) {
    //     var bid = global.buttons[i];
    //     if (instance_exists(bid)) instance_destroy(bid);
    //}
     global.buttons        = [];
     global.restart_button = -1;
     global.quit_button    = -1;

     // 4) Destroy the prompt immediately
     instance_destroy();
 }

 // Quit button pressed?
 if (button_pressed(global.quit_button)) {
     // 5.0 Clean up prompt + buttons just like above
     global.revival_prompt_active = false;
     //for (var i = 0; i < array_length(global.buttons); i++) {
     //    var bid = global.buttons[i];
     //    if (instance_exists(bid)){ show_debug_message("obj_bground.id " + string(obj_bground.id) + " " & string (bid)); instance_destroy(bid);}
     //}
     global.buttons        = [];
     global.restart_button = -1;
     global.quit_button    = -1;
     global.has_used_revival    = false;
     global.has_used_revival    = false;

     instance_destroy();

     // 6.0 Go back to menu/restart
     game_restart();
 }
