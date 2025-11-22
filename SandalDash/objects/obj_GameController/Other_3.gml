// Clean up the data structure to prevent memory leaks
ds_list_destroy(path_list);

// Clean Up Particles
part_type_destroy(global.pt_explosion);
part_system_destroy(global.ps_player_explosion);