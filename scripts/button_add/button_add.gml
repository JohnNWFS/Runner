// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function button_add(_x, _y, _w, _h, _label) {
    var btn = {
        x: _x,
        y: _y,
        w: _w,
        h: _h,
        label: _label,
        hovered: false,
        pressed: false
    };
    array_push(global.buttons, btn);
    return array_length(global.buttons) - 1; // Return index as button ID
}


