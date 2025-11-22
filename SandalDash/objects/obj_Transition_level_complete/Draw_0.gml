// Set the color and transparency
draw_set_alpha(alpha);
draw_set_color(c_black);

// Draw a filled rectangle that covers the entire view/screen
draw_rectangle(0, 0, camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]), false);

// Reset the alpha and color for other drawing
draw_set_alpha(1);
draw_set_color(c_white);