/// 5.0 Scroll foreground
/// 5.0 Scroll the foreground (only when game is running)
if (!global.is_paused 
 && !global.start_rewind 
 && !global.pause_after_knockback)
{
    offset_f += obj_heartbeat.scroll_speed * parallax_speed;
    if (offset_f >= tile_w) offset_f -= tile_w;
}

// B) While rewinding, scroll backward at your rewind step (4px) × ¼:
else if (global.start_rewind)
{
    offset_f -= 4 * parallax_speed;
}

// C) Wraparound:
if (offset_f >= tile_w) offset_f -= tile_w;
if (offset_f < 0)          offset_f += tile_w;