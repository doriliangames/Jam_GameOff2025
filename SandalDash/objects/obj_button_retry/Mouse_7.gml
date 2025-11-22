
if ((room == rm_level_completed)||(room == rm_game_completed)){
   global.score_total = global.score_total-global.score_level;
}
room_goto(global.current_room);
