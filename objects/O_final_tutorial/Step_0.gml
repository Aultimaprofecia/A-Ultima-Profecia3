
 // ==========================================
 // ESPERAR 3 SEGUNDOS
 // ==========================================

if (estado == 0)
{
    tempo--;

    if (tempo <= 0)
    {
        estado = 1;
    }
}


// ==========================================
// ESCURECER A TELA
// ==========================================

if (estado == 1)
{
    escurecer += 0.01;

    if (escurecer >= 1)
    {
        escurecer = 1;

        // Começar a animação do início
        quadro_atual = 0;

        estado = 2;
    }
}


// ==========================================
// REVELAR E REPRODUZIR A SPRITE
// ==========================================

if (estado == 2)
{
    // Avançar a animação
    quadro_atual += velocidade_animacao;

    // Verificar se chegou ao último quadro
    if (quadro_atual >= total_quadros)
    {
        quadro_atual = total_quadros - 1;

        tempo = room_speed;
        estado = 3;
    }

    // Revelar lentamente a animação
    if (escurecer > 0)
    {
        escurecer -= 0.01;

        if (escurecer < 0)
        {
            escurecer = 0;
        }
    }
}


// ==========================================
// ESPERAR A ANIMAÇÃO TERMINAR
// ==========================================

if (estado == 3)
{
    tempo--;

    if (tempo <= 0)
    {
        estado = 4;
    }
}


// ==========================================
// BOTÃO APARECE
// ==========================================

if (estado == 4)
{
    botao_alpha += 0.03;

    if (botao_alpha >= 1)
    {
        botao_alpha = 1;
    }

    // CLIQUE NO BOTÃO

    var mouse_x_gui = device_mouse_x_to_gui(0);
    var mouse_y_gui = device_mouse_y_to_gui(0);

    if (botao_alpha >= 1)
    {
        if (
            mouse_x_gui > botao_x - botao_largura / 2 &&
            mouse_x_gui < botao_x + botao_largura / 2 &&
            mouse_y_gui > botao_y - botao_altura / 2 &&
            mouse_y_gui < botao_y + botao_altura / 2
        )
        {
            if (mouse_check_button_pressed(mb_left))
            {
                // REMOVER CONTROLES MOBILE

                with (O_letraW) instance_destroy();
                with (O_letraA) instance_destroy();
                with (O_letraS) instance_destroy();
                with (O_letraD) instance_destroy();

                with (O_Up) instance_destroy();
                with (O_down) instance_destroy();
                with (O_left) instance_destroy();
                with (O_right) instance_destroy();
			    with (O_letraV) instance_destroy();
				with (O_letraE) instance_destroy();

                // VOLTAR AO MENU
                room_goto(RM_inicial);
// REINICIAR O JOGO COMPLETAMENTE
game_restart();
            }
        }
    }
}
