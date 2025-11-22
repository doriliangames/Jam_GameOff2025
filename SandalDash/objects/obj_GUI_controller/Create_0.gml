// this controls the displaz of the buttons
layer_name = "UILayer_Botones";
room_name = room;
if ((room_name == rm_home)||(room_name == rm_game_over)||(room_name==rm_level_completed)||(room_name==rm_game_completed))
{
    layer_set_visible(layer_name, false);
    layer_set_visible("UILayer_Score", false);
}
else 
{
	layer_set_visible(layer_name, true);
    layer_set_visible("UILayer_Score", true);
}

