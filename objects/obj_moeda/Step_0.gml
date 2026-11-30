var mouse_em_cima = position_meeting(mouse_x, mouse_y, id);

// Efeito ao passar o mouse
if (mouse_em_cima)
{
    alvo_x = 1.12;
    alvo_y = 0.88;
}
else
{
    alvo_x = 1;
    alvo_y = 1;
}

// Clique
if (mouse_check_button_pressed(mb_left) && mouse_em_cima)
{
    tempo_clique = 10;
}

// Animação do clique
if (tempo_clique > 0)
{
    tempo_clique--;

    alvo_x = 1.15;
    alvo_y = 0.80;
}

// Suavização
escala_x = lerp(escala_x, alvo_x, 0.25);
escala_y = lerp(escala_y, alvo_y, 0.25);