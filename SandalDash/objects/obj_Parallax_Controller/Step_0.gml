// 1. Get the current camera's Y position.
var _camera_y = camera_get_view_y(view_camera[0]);

// 2. Define the Parallax Scroll Factor.
// This is the percentage of the camera movement the background will match.
// For a slow background (like distant mountains), use a low value (e.g., 0.2).
// Since you want a FIXED background, you'll need a different factor (see below).
var _scroll_factor = 0.2; 

// 3. Calculate the new Y position for the background layer.
// We only care about vertical movement for your game.
var _new_y = _camera_y * _scroll_factor;

// 4. Apply the new position to the background layer.
layer_y("bg_long_image", _new_y);