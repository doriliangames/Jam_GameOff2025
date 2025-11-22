var _moving_instance = instance_find(obj_to_move, 0); 

if (instance_exists(_moving_instance)) {
    
    _moving_instance.is_rotating = true;
	_moving_instance.target_rotation = _moving_instance.image_angle + 90; 
	audio_play_sound(snd_dash, 10, false);
	
}