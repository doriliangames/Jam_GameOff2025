/// @description Camera Shake Logic

// Check if we still need to shake the camera
if (shake_duration > 0)
{
    // 1. Calculate random offsets
    // Get a random value between -magnitude and +magnitude
    var _offset_x = random_range(-shake_magnitude, shake_magnitude);
    var _offset_y = random_range(-shake_magnitude, shake_magnitude);
    
    // 2. Apply the offset to the camera view position
    var _cam = view_camera[0];
    var _cam_x = camera_get_view_x(_cam);
    var _cam_y = camera_get_view_y(_cam);
    
    // Apply the temporary random offset
    camera_set_view_pos(_cam, _cam_x + _offset_x, _cam_y + _offset_y);

    // 3. Decay and reduce magnitude
    shake_duration -= 1;
    // Gradually reduce the magnitude so the shake fades out instead of stopping suddenly
    shake_magnitude *= 0.9; 
}
else
{
    // When shake_duration hits 0, ensure the camera snaps back to its intended position.
    // This is vital to prevent an awkward final offset.
    // If obj_camera still exists and is not tracking (because target is gone):
    if (instance_exists(obj_camera))
    {
        // Get the view position from the camera object (its last known position before the shake)
        var _cam = view_camera[0];
        var _ideal_x = camera_get_view_x(_cam); 
        var _ideal_y = camera_get_view_y(_cam);

        // Reset the camera to its last non-shaking position
        camera_set_view_pos(_cam, _ideal_x, _ideal_y); 
    }
}