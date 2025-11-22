// This code runs AFTER all instances in the room have been created.

// 1. Find all obj_path instances and prepare for sorting
var _temp_array = [];
var _count = 0;

with (obj_path) {
    // Store an array [path_index, instance_id] for each path point
    _temp_array[_count] = [path_orden, id];
    _count++;
}

// 2. Sort the temporary array using the custom comparison function (scr_sort_path_index)
array_sort(_temp_array, scr_sort_path_index); 

// 3. Populate the final ds_list using the sorted IDs
for (var i = 0; i < _count; i++;) {
    // The instance ID is the second element in our temporary array: [1]
    ds_list_add(path_list, _temp_array[i][1]);
}

/* --- DEBUG: Print the contents of the sorted array (Optional, for verification) ---
show_debug_message("--- ARRAY CONTENTS (SORTED) ---");
for (var i = 0; i < array_length(_temp_array); i++) {
    var _index = _temp_array[i][0];
    var _id = _temp_array[i][1];
    show_debug_message("Element " + string(i) + ": [Index: " + string(_index) + ", ID: " + string(_id) + "]");
}
show_debug_message("-----------------------------------");
*/