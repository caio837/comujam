
if (dialogo_ativo && !encerrando)
{
    // Efeito de texto aparecendo aos poucos
    if (digitando)
    {
        contador++;

        if (contador >= velocidade_texto)
        {
            contador = 0;

            texto_atual = string_copy(
                falas[fala_atual],
                1,
                string_length(texto_atual) + 1
            );
			

            if (string_length(texto_atual) >= string_length(falas[fala_atual]))
            {
                digitando = false;
            }
        }
    }

    // Avançar diálogo
    if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left))
    {
        if (digitando)
        {
            texto_atual = falas[fala_atual];
            digitando = false;
        }
        else
        {
            // Impede avançar da terceira fala sem clicar na moeda
            if (fala_atual == 2 && !global.moeda_clicada)
            {
                // Não faz nada
            }
            else
            {
                fala_atual++;

                if (fala_atual == 2)
                {
                    global.moeda_liberada = true;
                }

                if (fala_atual >= array_length(falas))
                {
                    encerrando = true;
                }
                else
                {
                    texto_atual = "";
                    digitando = true;
                    contador = 0;
                }
            }
        }
    }
}

// Atualizar movimento do dragão
if (instance_exists(obj_dragao))
{
    obj_dragao.falando = dialogo_ativo && digitando;
}

// Liberar quarta fala após clicar na moeda
if (global.moeda_clicada && fala_atual == 2 && !encerrando)
{
    fala_atual = 3;

    texto_atual = "";
    digitando = true;
    contador = 0;
}

// Encerramento da introdução
if (fala_atual >= array_length(falas))
{
    encerrando = true;
}

// Animação de saída
if (encerrando)
{
    if (instance_exists(obj_dragao))
    {
        obj_dragao.falando = false;
        obj_dragao.image_alpha = lerp(obj_dragao.image_alpha, 0, 0.05);

        if (obj_dragao.image_alpha <= 0.05)
        {
            with (obj_dragao)
            {
                instance_destroy();
            }
        }
    }

    if (instance_exists(obj_sombra))
    {
        obj_sombra.alpha_sombra = lerp(obj_sombra.alpha_sombra, 0, 0.05);

        if (obj_sombra.alpha_sombra <= 0.05)
        {
            with (obj_sombra)
            {
                instance_destroy();
            }
        }
    }

    // Finalizar quando os dois desaparecerem
    if (!instance_exists(obj_dragao) && !instance_exists(obj_sombra))
    {
        dialogo_ativo = false;
        instance_destroy();
    }
}

