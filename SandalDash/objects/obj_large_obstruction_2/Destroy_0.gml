/// @description Create Fragments and Burst

// 1. Define how many small enemies (fragments) to create
var _num_fragments = 50; 

// 2. Loop to spawn the fragments
for (var i = 0; i < _num_fragments; i++)
{
    // A. Create a new instance of the smaller enemy.
    // The "Instances" layer is a common default layer name. Adjust if needed.
    var _new_enemy = instance_create_layer(x, y, "Instances_bubbles", obj_small_obstruction_1);
    
    // B. Give the new enemy a random direction (0 to 360 degrees) 
    // and a random speed to make it burst outwards.
    _new_enemy.direction = random_range(0, 360);
    _new_enemy.speed = random_range(2, 3);
    
}