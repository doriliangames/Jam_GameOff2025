// Equivalent to the left pressed event

var _controller = instance_find(obj_GameController, 0); 
var _moving_inst = _controller.moving_instance;


if (instance_exists(_controller)) {
    
    var _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
    var _current_id = ds_list_find_value(_controller.path_list, _controller.current_target_index-1);
    
    if (_current_id.is_bifurcation)
    {
        var _chosen_angle = normalize_angle(_moving_inst.image_angle);
        // Choose path according to angle
        // Convention: Vertical has the next path_order after the bifurcation
        // Horizontal has the last one instance before the unification
        if ( (_chosen_angle==0) || (_chosen_angle==180) ) 
        {
            // vertical. keeps the target id
            _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
            _controller.is_inside_bifurcation = true;
        }
        else 
        {
        	// horizontal. jump to the next target id (path_order + 1)
            _controller.current_target_index++;
            _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
            _controller.is_inside_bifurcation = true;
        }
    }
    else 
    {
        if (_controller.is_inside_bifurcation){
            if(_current_id.is_last_vertical_path)
            {
                _controller.current_target_index++;
                _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
                _controller.is_inside_bifurcation = false;
            }
            else if (_current_id.is_last_horizontal_path) {
            	_target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
                _controller.is_inside_bifurcation = false;
            }
            else {
            	_controller.current_target_index++;
                _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
            }
            
        }
        else {
        	// keeps the target id
    _target_id = ds_list_find_value(_controller.path_list, _controller.current_target_index);
        }
    
    }
        
    
        // AFTER getting the right target id:
        
        
        // Check if both instances exist
    if (instance_exists(_target_id) && instance_exists(_moving_inst)) {
        // Set the target coordinates on the moving object
        _moving_inst.target_x = _target_id.x;
        _moving_inst.target_y = _target_id.y;
        _moving_inst.is_moving = true; // Start movement!!!!!
		
		//dash effect
		// Call the dash script, passing _target_id coordinates
        with (_moving_inst)
        {
            scr_start_dash(_target_id.x, _target_id.y);
        }
        
        // dash sound
         audio_play_sound(snd_dash, 10, false);
    
    }
}