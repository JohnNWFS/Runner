/// @description Insert description here
// You can write your code in this editor
/// 2.0 Scroll the midground
/// 2.0 Scroll the midground (only when game is running)
if (!global.is_paused 
 && !global.start_rewind 
 && !global.pause_after_knockback)
{
    offset += obj_heartbeat.scroll_speed * parallax_speed;
    if (offset >= tile_w) offset -= tile_w;
}

// B) While rewinding, scroll backward at your rewind step (4px) × ¼:
else if (global.start_rewind)
{
    offset -= 4 * parallax_speed;
}

// C) Wraparound:
if (offset >= tile_w) offset_m -= tile_w;
if (offset < 0)          offset_m += tile_w;