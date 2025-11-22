// Initialize data structures and movement state
path_list = ds_list_create();       // Will hold the sorted instance IDs
current_target_index = 0;           // Index in the list we are currently moving towards
moving_instance = instance_find(obj_to_move, 0); // Get the ID of the object that moves (obj_A)
is_inside_bifurcation = false;

// Update the room for the game over or level completed screens
global.current_room = room;
global.next_room = room_next(global.current_room); 


// reset the level score
global.score_level = 0;

/// Initialize Particle System
// Create the system itself (only one system is usually needed per room/game)
global.ps_player_explosion = part_system_create();

// Define the particle type (the "look" of the explosion)
global.pt_explosion = part_type_create();

// --- Particle Settings (Adjust these values to fine-tune the effect) ---

// Shape and color
part_type_shape(global.pt_explosion, pt_shape_square); // You can use pt_shape_circle, pt_shape_pixel, etc.
part_type_color3(global.pt_explosion, c_green, c_yellow, c_green); // Start color 1, transition to color 2, end color 3
part_type_alpha3(global.pt_explosion, 1, 0.5, 0); // Start solid, fade to half-alpha, then disappear

// Movement
part_type_speed(global.pt_explosion, 8, 16, 0.4, 0.4); // Min speed 2, max 4, speed variation 0.1, gradual reduction 0.1
part_type_direction(global.pt_explosion, 0, 360, 0, 0); // Direction is random (0 to 360 degrees)
part_type_gravity(global.pt_explosion, 0.1, 270); // Small downward pull (like debris)

// Life and Size
part_type_life(global.pt_explosion, 30, 60); // Particles last between 30 and 60 frames
part_type_size(global.pt_explosion, 0.5, 1.5, 0.01, -0.01); // Start small, max size 1.5, slow growth, then shrink