if (!audio_is_paused(global.music_instance)){
    
    audio_pause_sound(global.music_instance);
    global.music_on = false;
    image_index = 1;
}
else {
	audio_resume_sound(global.music_instance);
    global.music_on = true;
    image_index = 0;
}