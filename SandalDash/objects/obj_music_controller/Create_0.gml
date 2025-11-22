/// @description Initialize Game Music

// Check if the music is already playing (prevents multiple copies if object is persistent)


if (!audio_is_playing(snd_music))
{
    // 2. Play the sound
    // audio_play_sound(index, priority, loop)
    // Priority: Lower number plays *over* higher numbers if channels are limited (use 0 for important BGM)
    // Loop: Use true (1) because we set the sound asset to loop, but explicitly stating it ensures it.
    
    global.music_instance = audio_play_sound(snd_music, 0, true);
    
    // Storing the instance ID (global.music_instance) is useful for later control (pausing/stopping).
}
 