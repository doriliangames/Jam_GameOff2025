// 'other' refers to the instance of obj_path that was collided with.

// 1. First, verify we've actually arrived at the target point.
// This prevents the check from running repeatedly while obj_A is just passing over points.
// We compare the collided object's ID with the current target ID stored in the controller.







var _controller = instance_find(obj_GameController, 0);


if (instance_exists(_controller)) {
	
	
    // Get the ID of the intended next target (based on the controller's index)
    var _expected_target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);

    // Check if the object we collided with is the target we just moved to.
    if ((other.id == _expected_target_id)) {
        
        
        
        
        
        
        
        if(other.is_booster){ 
            _controller.current_target_index++;
            with(obj_button_move){
                event_user(0);
            }
            
        }
        else
        {
            
        
        
        // Perform the Rotation Check
        // Get the rotation of the moving object (us) and the path object (other)
        var _mover_angle = normalize_angle(image_angle);
        var _path_angle = normalize_angle(other.image_angle);
        
        // Check if the rotations are an exact match
		
        if (_mover_angle == _path_angle) {
            // MATCH: Game continues. 
            // The movement system handles stopping at the target point (in the Step Event).
            // You can add a success sound or effect here if desired.
            // 2. Sound Effect 🔊
			audio_play_sound(snd_correct, 10, false);
            
            // Increment the index to move to thge next target.
            _controller.current_target_index++;
		  
		   // HERE is when the player reaches the last target. 
            if (_controller.current_target_index >= ds_list_size(_controller.path_list)) 
		      {
                audio_play_sound(snd_level_completed, 10, false);
                var transition = instance_create_layer(0, 0, "Transition", obj_Transition_level_complete);
		      } 
        } 
        else 
        {
            // NO MATCH: Player loses and game restarts.
            // OPTIONAL: Add a game over visual/sound effect here         
            // Call game_restart() to reset the entire game state.
            instance_destroy();
        }
        }
        }
    }
