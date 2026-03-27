// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function button_pressed(_id) {
    if (is_array(global.buttons) && _id >= 0 && _id < array_length(global.buttons)) {
        var btn = global.buttons[_id];
        if (is_struct(btn) && btn.hovered && mouse_check_button_pressed(mb_left)) {
           // global.revival_prompt_active = false;
			return true;
        }
    }
    return false;
}