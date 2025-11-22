// text settings
draw_set_font(Font_Score);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_colour(c_white);
draw_set_alpha(1);

draw_text(x,y, "TOTAL  " + string(global.score_total));


// reset settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
draw_set_font(-1);