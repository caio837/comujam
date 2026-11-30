draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y,
    escala_x,
    escala_y,
    image_angle,
    image_blend,
    image_alpha
);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_set_color(c_white);

if (nivel == 0)
{
    draw_text(x, y + 50, "-100 moedas");
}
else if (nivel == 1)
{
    draw_text(x, y + 50, "-300 moedas");
}
else if (nivel == 2)
{
    draw_text(x, y + 50, "-500 moedas");
}
else if (nivel == 3)
{
    draw_text(x, y + 50, "-5000 moedas");
}

else if (nivel == 4)
{
    draw_text(x, y + 50, "-10000 moedas");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);