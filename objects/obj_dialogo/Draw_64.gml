if (dialogo_ativo)
{
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();

    // Fundo da caixa
    draw_set_color(make_color_rgb(10, 20, 45));
    draw_rectangle(30, gh - 150, gw - 30, gh - 25, false);

    // Borda
    draw_set_color(make_color_rgb(70, 120, 200));
    draw_rectangle(30, gh - 150, gw - 30, gh - 25, true);

    // Nome do personagem
    draw_set_color(make_color_rgb(100, 180, 255));
    draw_text(50, gh - 135, "Dragao");

    // Texto
    draw_set_color(c_white);
    draw_text(50, gh - 100, texto_atual);

    // Indicador
    if (!digitando)
    {
        draw_text(gw - 65, gh - 55, "V");
    }
}

draw_set_color(c_white);

