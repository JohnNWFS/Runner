/// @description Insert description here
// You can write your code in this editor

/// obj_respawn_point – Draw Event
// Draw your normal sprite first:
draw_self();

// If flagged, shoot out a V of interspaced, random-color lines:
if (highlight) {
	var origin_x = x+sprite_width/2; //TODO Change to particle system
	var origin_y = y;
    var nLines   = 8;             // number of lines per arm
    var armLen   = 32;            // base length of each line
    var spacing  = 4;             // extra length per step
    for (var i = 0; i < nLines; i++) {
        // pick a bright random color
        var col = make_color_rgb(
            irandom(200) + 55,
            irandom(200) + 55,
            irandom(200) + 55
        );
        draw_set_color(col);

        // offset grows so lines fan outward
        var off = i * spacing;

        // left arm: from (x,y) up-and-left

        draw_line(
            origin_x, origin_y,
            origin_x - (armLen + off),
            origin_y - (armLen - off)
        );

        // right arm: from (x,y) up-and-right
        draw_line(
            origin_x, origin_y,
            origin_x + (armLen + off),
            y - (armLen - off)
        );
    }

    // only do it once per spawn:
    highlight = false;
}
