/// 4.0 Initialize foreground parallax + scaling
parallax_speed = 0.5;                      // ½ of scroll_speed
spr        = spr_foreground;               // your large sprite
orig_w     = sprite_get_width(spr);
orig_h     = sprite_get_height(spr);

// scale for ¼ height too (or choose another fraction)
scale_f    = (room_height / 4) / orig_h;

// scaled dims
tile_w   = orig_w * scale_f;
tile_h  = orig_h * scale_f;

offset_f   = 0;
y_pos    = room_height - tile_h;      // bottom-aligned
