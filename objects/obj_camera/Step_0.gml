if (duracao > 0)
{
    duracao--;

    var shake_x = random_range(-intensidade, intensidade);
    var shake_y = random_range(-intensidade, intensidade);

    camera_set_view_pos(
        view_camera[0],
        x_original + shake_x,
        y_original + shake_y
    );
}
else
{
    intensidade = 0;

    camera_set_view_pos(
        view_camera[0],
        x_original,
        y_original
    );
}