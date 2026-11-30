var cam = view_camera[0];

var cx = camera_get_view_x(cam);
var cy = camera_get_view_y(cam);

var largura = camera_get_view_width(cam);
var altura = camera_get_view_height(cam);

var inicio_x = floor(offset_x / tamanho);
var inicio_y = floor(offset_y / tamanho);

var colunas = ceil(largura / tamanho) + 2;
var linhas = ceil(altura / tamanho) + 2;

draw_set_color(make_color_rgb(15, 30, 65));
draw_rectangle(cx, cy, cx + largura, cy + altura, false);

for (var i = -1; i < colunas; i++)
{
    for (var j = -1; j < linhas; j++)
    {
        if ((i + inicio_x + j + inicio_y) mod 2 == 0)
        {
            draw_set_color(make_color_rgb(25, 55, 110));
        }
        else
        {
            draw_set_color(make_color_rgb(15, 30, 65));
        }

        var xx = cx + i * tamanho + (offset_x mod tamanho);
        var yy = cy + j * tamanho + (offset_y mod tamanho);

        draw_rectangle(
            xx, yy,
            xx + tamanho,
            yy + tamanho,
            false
        );
    }
}

draw_set_color(c_white);