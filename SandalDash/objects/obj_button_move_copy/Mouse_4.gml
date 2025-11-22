/*
var _controller = instance_find(obj_GameController, 0); 

if (instance_exists(_controller)) {
    
    // 1. Get the target instance's ID from the list
    var _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
    
    // 2. Check if the target instance and the moving instance exist
    var _moving_inst = _controller.moving_instance;
    
    if (instance_exists(_target_id) && instance_exists(_moving_inst)) {
        // 3. Set the target coordinates on the moving object
        _moving_inst.target_x = _target_id.x;
        _moving_inst.target_y = _target_id.y;
        _moving_inst.is_moving = true; // Start movement!!!!!
		
		//dash effect
		// Call the dash script, passing obj_B's (_target_id) coordinates
        with (_moving_inst)
        {
            scr_start_dash(_target_id.x, _target_id.y);
        }
        
        // dash sound
         audio_play_sound(snd_dash, 10, false);
    }
   
}
 */