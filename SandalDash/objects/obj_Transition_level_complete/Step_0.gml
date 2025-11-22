// 1. Increase the alpha value
alpha += fade_speed;

// 2. Check if the fade-out is complete (screen is solid black)
if (alpha >= 1) {
    // 3. Switch the room
    if (room == rm_level_07){
        room_goto(rm_game_completed);
    }
    else{
      room_goto(rm_level_completed);  
    }
    
    
    // 4. Reset alpha for the fade-in effect in the new room
    alpha = 1; 
    fade_speed *= -1; // Reverse the fade speed for fade-in
}

// 5. Check if the fade-in is complete (object is no longer needed)
if (alpha <= 0 && fade_speed < 0) {
    instance_destroy(); // Remove the persistent object
}