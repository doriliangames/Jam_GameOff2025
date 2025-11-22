/// @description Apply Bobbing Animation

// 1. Increment the timer by the animation speed.
// Using modulo 360 ensures the timer loops from 0 to 359, which is useful for sin/cos functions.
animation_timer = (animation_timer + animation_speed) % 360;

// 2. Calculate the vertical offset using the sine wave.
// sin(degtorad(angle)) returns a value between -1 and 1.
var _y_offset = -sin(degtorad(animation_timer)) * animation_amplitude;

// 3. Apply the offset to the stored starting position.
// This makes the coin bob relative to where it was placed in the room.
y = y_start + _y_offset;