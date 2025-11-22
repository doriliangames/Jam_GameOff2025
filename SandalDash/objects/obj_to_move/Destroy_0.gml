/// @description Create Fragments and Burst

var _num_fragments = 1;

// 2. Loop to spawn the fragments
for (var i = 0; i < _num_fragments; i++)
{
    // A. Create a new instance of the smaller enemy.
    var _new_enemy_left = instance_create_layer(x, y, "Instances_destroy", obj_small_obstruction_1);
    var _new_enemy_right = instance_create_layer(x, y, "Instances_destroy", obj_small_obstruction_2);
    
    // B. Give the new enemy a random direction and speed.
    _new_enemy_left.direction = random_range(120, 240); // Target a generally 'left' burst direction
    _new_enemy_left.speed = random_range(10, 15);
    
    _new_enemy_right.direction = random_range(300, 60); // Target a generally 'right' burst direction (300 to 60 wraps around)
    _new_enemy_right.speed = random_range(10, 15);
    
    // C. Add Initial Rotation and Angular Speed
    
    // Set an initial random visual angle
    _new_enemy_left.image_angle = random_range(0, 360);
    // Assign a rotation speed (e.g., 5 to 15 degrees per step, positive or negative for clockwise/counter-clockwise)
    _new_enemy_left.rotation_speed = random_range(-15, 15); 
    
    // Do the same for the right fragment
    _new_enemy_right.image_angle = random_range(0, 360);
    _new_enemy_right.rotation_speed = random_range(-15, 15);
}

// 2. Sound Effect 🔊
// Play the explosion sound immediately. Use a low priority (e.g., 10) 
// and ensure it doesn't loop (0).
audio_play_sound(snd_explosion, 10, false);

// 3. Camera Shake Setup (New Code)
var _manager = instance_find(obj_restart_manager, 0);
if (instance_exists(_manager))
{
    // Set the flag to true (for Game Over text)
    _manager.game_over_active = true;
    
    // Tell the manager to activate the camera shake
    _manager.shake_duration = 15; // Shake for 15 frames (0.25 seconds at 60 FPS)
    _manager.shake_magnitude = 8;  // Maximum distance (in pixels) the camera can move
    
    // Schedule the Game Restart
    _manager.alarm[0] = room_speed * 2; 
}