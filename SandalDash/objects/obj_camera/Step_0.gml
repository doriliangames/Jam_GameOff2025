// 1. Define Camera and Target
var _cam_id = view_camera[0];
var _target = target;

if (instance_exists(_target))
{

// Define Camera Dimensions
var _cam_w = camera_get_view_width(_cam_id);
var _cam_h = camera_get_view_height(_cam_id);

// Calculate Ideal Target Positions
// Horizontal: Center the camera on the target's X position.
// Note: If you want the camera to be fixed horizontally, use: var _ideal_x = 0; 
var _ideal_x = _target.x - (_cam_w / 2);

// Vertical: Find the ideal Y position (top of the camera view)
var _ideal_y = _target.y - (_cam_h / 2);

// Apply Clamping (Keep Camera in Room)
_ideal_x = clamp(_ideal_x, 0, room_width - _cam_w);
_ideal_y = clamp(_ideal_y, 0, room_height - _cam_h);

// Apply LERP for Vertical Smoothing (Y-axis only)
// The X position is updated instantly (or simply centered) for quick response.
// '0.1' is the smoothing factor—adjust this value (0.01 to 0.3 are common).
var _new_x = _ideal_x;
var _new_y = lerp(camera_get_view_y(_cam_id), _ideal_y, 0.1); 

// Update the Camera
camera_set_view_pos(_cam_id, _new_x, _new_y);

}

// set the layer dash_rotate_buttons at the same speed to the camera
// Get the layer ID
var _layer_id = layer_get_id("Botones");

// Set the layer's origin to the camera's current view position
// This offsets the layer opposite to the camera's movement, canceling out the scroll.
// Multiplying the camera's position by 0 *effectively* sets the parallax factor to 0.

layer_x(_layer_id, camera_get_view_x(_cam_id));
layer_y(_layer_id, camera_get_view_y(_cam_id));