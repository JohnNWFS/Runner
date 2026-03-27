// 1) Handle pause state: block jump input but allow falling
var isKnockbackPaused = global.pause_after_knockback;
var isHardPaused      = global.is_paused;  // for rewinds etc.

// 2) Apply gravity (but not during active knockback or countdown pause)
if (!global.knockback_active && !global.pause_after_knockback) {
    vspd += grav;
    vspd = min(vspd, 6);
}
		
// 3) Jump input only if not paused by knockback or rewind
if (!isKnockbackPaused && !global.knockback_active && !isHardPaused) {
    if (keyboard_check_pressed(vk_space) && jump_count < max_jumps) {
        vspd = jump_strength;
        jump_count++;
    }
}

// 4) Vertical collision & movement always runs (even during pause)
var total_v = vspd;
var dir_v   = sign(total_v);

for (var i = 0; i < abs(total_v); i++) {
    if (
         !place_meeting(x, y + dir_v, obj_surface)
      && !place_meeting(x, y + dir_v, obj_hazard)
    ) {

		{
        y += dir_v;
		}
        // In case we moved into a surface somehow
        var max_adjust = 10;
        while (place_meeting(x, y, obj_surface) && max_adjust > 0) {
             y -= 1;
             max_adjust--;
        }
    } else {
        // Landed
        vspd = 0;
        if (!isKnockbackPaused && !isHardPaused) {
            jump_count = 0;
        }
        break;
    }
}

// Lock player to bottom of room if fallen
if (y > room_height + 96) {
    y = room_height + 96;
}

// — 1. Sprite override: If paused (i.e., in countdown or revival), show fallen
if (global.is_paused) {
    if (sprite_index != spr_player_1_fallen) {
        sprite_index = spr_player_1_fallen;
        image_speed = 0.2; // slow idle/fallen loop
    }
}
else {
    // — 2. Determine airborne or grounded
    var is_airborne = (vspd < 0) || (!place_meeting(x, y + 1, obj_surface) && vspd != 0);

    if (is_airborne) {
        if (sprite_index != spr_player_1_jump) {
            sprite_index = spr_player_1_jump;
            image_speed = 0.4; // default jump speed
        }
    } else {
        // — 3. Grounded = running
        if (sprite_index != spr_player_1) {
            sprite_index = spr_player_1;
            image_speed = 0; // we'll control manually
            image_index = 0; // reset frame when switching to run
        }

        // Manually animate based on scroll speed
        var speed_factor = obj_heartbeat.scroll_speed / obj_heartbeat.default_scroll_speed;
        image_index += 0.3 * speed_factor; // tweak this as needed

        if (image_index >= sprite_get_number(sprite_index)) {
            image_index = 0;
        }
    }
}
