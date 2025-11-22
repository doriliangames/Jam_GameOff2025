if (is_moving) {
    // 1. Calculate the distance to the target
    var _distance = point_distance(x, y, target_x, target_y);

    // 2. Check if we are still far enough away to move
    if (_distance > move_speed) {
        // Use the built-in function to move towards the target point
        move_towards_point(target_x, target_y, move_speed);
       
    } else {
        // We've arrived or are very close. Snap to the exact destination.
        x = target_x;
        y = target_y;
        speed = 0; // Stop any existing movement
        is_moving = false; // Stop the movement logic
    }
}

// Rotation section ----------------------------------------------------------

if (is_rotating) 
{
    var _controller = instance_find(obj_GameController, 0);
    var _current_id = ds_list_find_value(_controller.path_list, _controller.current_target_index-1);
    
    // Use the angle_difference function to find the shortest distance
    var _diff = angle_difference(target_rotation, image_angle); 

    // Clamp the difference so we don't overshoot the target angle
    image_angle += clamp(_diff, -rotation_speed, rotation_speed);
    
    

    // Optional: snap to the target if the difference is tiny to prevent jitter
    if (abs(_diff) < rotation_speed) {
        image_angle = target_rotation;
		is_rotating = false;
    }
    
    _current_id.image_angle = image_angle;
}


// -------------------- DASHING ---------------------------------------------
// 1. Active Dash Movement and Stop Condition
if (is_dashing)
{
    // Check if we have passed or are very close to the target
    var _distance_to_target = point_distance(x, y, target_x, target_y);
    
    // --- NEW STOP CONDITION ---
    if (_distance_to_target <= dash_speed) // If the next step will overshoot
    {
        // Snap to the target and stop the dash
        x = target_x; 
        y = target_y;
        
        is_dashing = false;
        hspd = 0; 
        vspd = 0;
    }
    else // Keep moving toward the target
    {
        x += hspd;
        y += vspd;
        
        // Dash trail effect (same as before)
        if (dash_timer mod 2 == 0) 
        {
            instance_create_layer(x, y, "Instances", obj_dash_trail);
        }
        
        // Decrement timer is now OPTIONAL, but good for visual effects/clamping
        dash_timer -= 1;
    }
}

// 2. Cooldown Logic
if (!can_dash)
{
    cooldown_timer -= 1;
    if (cooldown_timer <= 0)
    {
        can_dash = true;
    }
}

// --------------------- Collision with the barrier

// Check for collision with the barrier
if (place_meeting(x, y, obj_barrier))
{
// Game Over Logic: Forcing the player to restart or go to a game over screen
instance_destroy();
}