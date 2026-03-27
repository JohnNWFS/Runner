// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// @func button_remove
/// @arg _id The index/ID of the button to remove
/// @desc Removes the button at the given index from global.buttons
function button_remove(_id) {
    // Make sure the buttons array exists and _id is in range
    if (variable_global_exists("buttons")
     && is_array(global.buttons)
     && _id >= 0 
     && _id < array_length(global.buttons))
    {
        // Remove exactly one element at index _id
        global.buttons = array_delete(global.buttons, _id, 1);
    }
}
