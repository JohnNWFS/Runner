/// @description Insert description here
// You can write your code in this editor
// obj_revival_prompt — Create Event

global.buttons = [];

var bx = room_width/2 - 80;      // center‐X
var by = room_height/2 + obj_heartbeat.tile_height * 3;     // center‐Y
var bw = 160, bh = 40;
var pad = 10;

// Only show Restart if you have a revive left:
if (!global.has_used_revival) {
    global.restart_button = button_add(
        bx, by - (bh/2 + pad),
        bw, bh, "Use Revival"
    );
} else {
    global.restart_button = -1;
}

// Always show Quit, stacked below Restart:
global.quit_button = button_add(
    bx, by + (bh/2 + pad),
    bw, bh, "Quit Game"
);
