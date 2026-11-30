if (global.moeda_liberada)
{
    global.dinheiro -= 1 + soma * multiplicador;
	audio_play_sound(snd_1, 1, false);

    if (!global.moeda_clicada)
    {
        global.moeda_clicada = true;

        obj_camera.tremer_tela();

    }
}