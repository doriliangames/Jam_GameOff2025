target_x = x; // Initialize to current position
target_y = y; // Initialize to current position
move_speed = 100; // Adjust this value to change speed
is_moving = false;
is_rotating = false; 
target_rotation = 0;
rotation_speed = 45; // degrees per step
// Set to a lower depth, ensuring it draws on top
depth = -10;
bandera_overlap = 1;

function normalize_angle(angle) {
    return abs(angle) % 180;
}

// dashing

// DASH PARAMETERS
dash_speed = 15;        // The high velocity during the dash
dash_duration = 10;     // How long the dash lasts (in frames)
dash_cooldown = 60;     // Time until the next dash is ready (in frames)

// DASH STATE VARIABLES
can_dash = true;
is_dashing = false;
dash_timer = 0;
cooldown_timer = 0;

// MOVEMENT VARIABLES
hspd = 0;
vspd = 0;