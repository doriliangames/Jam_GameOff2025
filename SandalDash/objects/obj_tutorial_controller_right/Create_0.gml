/// @description Start Tutorial Sequence

// Define Layer for UI
// Sequences live on a Layer. We create a new layer with a high depth 
// (e.g., 10000) to ensure it draws *over* all instance layers (objects).
var _layer_name = "Instances";
var _layer_id = layer_get_id(_layer_name);


// Set Position
// Replace these with the screen coordinates where the player is meant to tap.
var x_position = 813; // Example: Center horizontally
var y_position = 4900; // Example: Three-quarters down the screen

// Create Sequence Instance
// We use 'layer_sequence_create' and store the unique ID of the sequence instance.
// This ID is crucial for destroying it later.
sequence_instance_id = layer_sequence_create(_layer_id, x_position, y_position, sqn_tap_hand_right);