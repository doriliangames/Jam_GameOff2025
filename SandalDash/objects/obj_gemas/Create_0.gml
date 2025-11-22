/// @description Coin Animation Setup

// 1. Store the coin's original Y position. This is the center point.
x_start = x;

// 2. Define the distance (in pixels) the coin moves up and down.
animation_amplitude = 250; // Moves 8 pixels up and 8 pixels down (16px total)

// 3. Define the speed of the animation. Higher is faster.
animation_speed = 2;

// 4. Initialize a timer/phase variable.
animation_timer = 0;