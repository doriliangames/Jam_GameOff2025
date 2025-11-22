// Custom index used by the controller to sort the path points.
// Must be manually set to a unique, sequential number in the Room Editor!
//path_orden = -1;

is_bifurcation = false;
is_last_vertical_path = false; //last instance before unification
is_last_horizontal_path = false; // last instance before unification
is_booster = false; 
is_end_of_game = false;

function normalize_angle(angle) {
    return abs(angle) % 180;
}