// Create Event

moving_instance = instance_find(obj_to_move, 0); // Get the ID of the object that moves (obj_A)
image_alpha = 0.5;      // Start semi-transparent
image_blend = c_white;  // Optional: You can make the trail a different color
image_xscale = moving_instance.image_xscale; // Inherit scale from the creator
image_yscale = moving_instance.image_yscale;
image_angle = moving_instance.image_angle;