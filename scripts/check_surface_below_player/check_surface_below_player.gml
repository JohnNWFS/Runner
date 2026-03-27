// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// Check if there's any obj_surface below the player within a reasonable distance
function check_surface_below_player() {
    var check_distance = room_height - obj_player.y + 100; // Check all the way down
    
    for (var i = 1; i <= check_distance; i++) {
        if (place_meeting(obj_player.x, obj_player.y + i, obj_surface)) {
            return true; // Found a surface below
        }
    }
    return false; // No surface found below
}