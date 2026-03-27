/// @description Insert description here
// You can write your code in this editor
/// 3.0 Tile-draw across the room width
var count = ceil(room_width / tile_w) + 1;
for (var i = 0; i < count; i++) {
    draw_sprite(spr_midground, 0, i * tile_w - offset, y);
}
