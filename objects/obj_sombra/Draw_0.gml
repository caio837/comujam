var cam = view_camera[0];

var cx = camera_get_view_x(cam);
var cy = camera_get_view_y(cam);
var largura = camera_get_view_width(cam);
var altura = camera_get_view_height(cam);

draw_set_color(c_black);
draw_set_alpha(alpha_sombra);
draw_rectangle(
    cx, cy,
    cx + largura, cy + altura,
    false
);

draw_set_alpha(1);
draw_set_color(c_white);