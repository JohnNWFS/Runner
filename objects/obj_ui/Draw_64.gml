/// obj_ui – Draw GUI (Unified Prompt + Countdown + HUD)

// A) Death-prompt overlay + buttons
if (global.revival_prompt_active) {
    // semi-transparent background
    draw_set_alpha(0.75);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);

    // prompt text
    draw_set_font(fnt_score);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
	// choose message based on whether a revive is still available
    var msg = (global.restart_button >= 0)
        ? "You fell! Revive?"
        : "Game over, no Revives left";
    draw_text(room_width/2, room_height/2 - 20, msg);

    // always show meters on the next line
    draw_text(room_width/2, room_height/2 + 20,
              "Meters: " + string(global.meters));

    // draw each button
    if (is_array(global.buttons)) {
        for (var i = 0; i < array_length(global.buttons); i++) {
            button_draw(i);
        }
    }
    // skip the rest of the HUD while prompt is active
    return;
}

// B) 3-2-1 rewind countdown
if (global.pause_after_knockback && global.countdown_value > 0) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_large);
    draw_set_color(c_white);
    draw_text(room_width/2, room_height/2, string(global.countdown_value));
    // continue on to draw HUD underneath
}

// C) Normal HUD (distance + hearts)
// Distance
draw_set_font(fnt_score);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(20, 20, "Meters: " + string(global.meters));

// Health (hearts)
var spacing = 40;
for (var i = 0; i < global.max_health; i++) {
    var spr = (i < global.player_health) ? spr_heart_full : spr_heart_empty;
    draw_sprite(spr, 0, 20 + i*spacing, 60);
}
