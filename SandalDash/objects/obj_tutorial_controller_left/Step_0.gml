/// @description Check for Dash Button Tap to Stop Tutorial

// Get the ID of the layer the sequence was created on.
// This name must match the name used in the Create Event ("Tutorial_UI_Layer").
var _layer_name = "Instances";
var _layer_id = layer_get_id(_layer_name);

// Check if the left mouse button (or touch) was pressed *this frame*
if (mouse_check_button_pressed(mb_left)) {
    
    // Check if the tap position is overlapping the dash button instance
    if (instance_position(mouse_x, mouse_y, obj_button_rotate)) {
        
        // 2. Check if the sequence instance exists on that layer before destroying it.
        // It now uses the required two arguments: layer ID and sequence element ID.
        if (_layer_id != -1 && layer_sequence_exists(_layer_id, sequence_instance_id)) {
            
            // 3. Destroy the running sequence instance
            layer_sequence_destroy(sequence_instance_id);
        }
        
        // 4. Destroy the controller object itself as its job is done
        instance_destroy();
    }
}