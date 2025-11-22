// Script: scr_sort_path_index

function scr_sort_path_index(a, b) {
    // a and b are sub-arrays: [path_index, instance_id]
    
    var _index_a = a[0]; // The path_index of element 'a'
    var _index_b = b[0]; // The path_index of element 'b'
    
    // Return -1 if a should come before b (Ascending order)
    if (_index_a < _index_b) {
        return -1; 
    } 
    // Return 1 if a should come after b
    if (_index_a > _index_b) {
        return 1;  
    } 
    // Return 0 if the order doesn't matter (they are equal)
    return 0;
}