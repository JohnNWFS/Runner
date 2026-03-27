// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// button_draw(id)
function button_draw(_id) {
    var btn = global.buttons[_id];
    var mx  = device_mouse_x_to_gui(0);
    var my  = device_mouse_y_to_gui(0);

    // Hover logic stays the same
    btn.hovered = (mx > btn.x && mx < btn.x + btn.w 
                && my > btn.y && my < btn.y + btn.h);

    // Draw the box
    draw_set_color(btn.hovered ? c_lime : c_white);
    draw_rectangle(btn.x, btn.y, btn.x + btn.w, btn.y + btn.h, false);

    // ————————————————
    // Text centering logic:

    // 1) Measure the string in the current font
    var txt = btn.label;
    var sw  = string_width(txt);
    var sh  = string_height(txt);

    // 2) Compute the “perfect center” position
    var tx = btn.x + (btn.w - sw) / 2;
    var ty = btn.y + (btn.h - sh) / 2;

    // 3) Apply any global tweaks (defaults to 0)
    if (!variable_global_exists("button_text_offset_x")) global.button_text_offset_x = 0;
    if (!variable_global_exists("button_text_offset_y")) global.button_text_offset_y = 0;
    tx += global.button_text_offset_x;
    ty += global.button_text_offset_y;

    // 4) Draw the text
    draw_set_color(c_black);
    // Use top-left alignment so tx/ty is treated as the actual pixel pos
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text(tx, ty, txt);
}
