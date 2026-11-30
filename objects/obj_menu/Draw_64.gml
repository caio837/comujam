draw_set_font(fnt_1);

var _largura = display_get_gui_width();
var _altura = display_get_gui_height();


var _texto = "Clique em qualquer botão para iniciar o jogo"

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _escala = 1 + sin(tempo) * 0.03;
var _movimento = sin(tempo * 1.2) * 3;

draw_set_color(c_white)


draw_text_transformed(_largura / 2, _altura / 2 + _movimento, _texto, _escala, _escala, 0);

draw_set_font(-1);