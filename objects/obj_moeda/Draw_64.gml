draw_set_font(fnt_1);
if (global.dinheiro <= -1)
{
	draw_set_color(c_red);
}
else
{
	draw_set_color(c_white);	
}

draw_text(370, 106, global.dinheiro);

draw_set_font(-1);
draw_set_color(-1);


draw_text(600, 13,"Clique:");
draw_text(670, 14, soma);

draw_text(600, 40,"Multiplicador:");
draw_text(730, 41,multiplicador);