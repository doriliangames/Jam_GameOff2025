function scr_start_dash(target_x, target_y){
/// @function scr_start_dash(target_x, target_y)
/// @param {real} target_x The X coordinate to dash toward
/// @param {real} target_y The Y coordinate to dash toward

// Check if a dash is possible
if (can_dash)
{
    is_dashing = true;
    can_dash = false;
    dash_timer = dash_duration;
    cooldown_timer = dash_cooldown;

    // Calculate the direction from obj_A's current position to the target
    var _dir = point_direction(x, y, argument[0], argument[1]);
    
    // Set the high-speed horizontal and vertical velocity
    hspd = lengthdir_x(dash_speed, _dir);
    vspd = lengthdir_y(dash_speed, _dir);
}
}