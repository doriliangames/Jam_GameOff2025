switch (room)
{
    case rm_level_00:
        texto = "LEVEL 1/8";
    break;

    case rm_level_01:
        texto = "LEVEL 2/8";
    break;

    case rm_level_02:
        texto = "LEVEL 3/8";
    break;

case rm_level_03:
        texto = "LEVEL 4/8";
    break;

case rm_level_04:
        texto = "LEVEL 5/8";
    break;

case rm_level_05:
        texto = "LEVEL 6/8";
    break;

case rm_level_06:
        texto = "LEVEL 7/8";
    break;

case rm_level_07:
        texto = "LAST LEVEL";
    break;


    
}

// text settings
draw_set_font(Font_Score);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_colour(c_white);
draw_set_alpha(1);

draw_text(x,y, texto);


// reset settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
draw_set_font(-1);