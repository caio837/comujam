var gw = display_get_gui_width();
var gh = display_get_gui_height();

if (final_iniciado)
{
    draw_set_color(c_black);

    draw_rectangle(
        0,
        gh - altura_preta,
        gw,
        gh,
        false
    );

    if (altura_preta >= gh)
    {
        draw_set_color(c_red);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(gw / 2, gh / 2, "VOCE FALIU");
		global.dinheiro = 0;

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

draw_set_color(c_white);