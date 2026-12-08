
var largura = display_get_gui_width();
var altura = display_get_gui_height();

// ==========================================
// SPRITE ANIMADA DE ENCERRAMENTO
// ==========================================

if (estado >= 2)
{
    draw_sprite_stretched_ext(
        Sprite140,
        floor(quadro_atual),
        0,
        0,
        largura,
        altura,
        c_white,
        1
    );
}


// ==========================================
// TELA PRETA
// ==========================================

if (escurecer > 0)
{
    draw_set_color(c_black);
    draw_set_alpha(escurecer);

    draw_rectangle(
        0,
        0,
        largura,
        altura,
        false
    );

    draw_set_alpha(1);
}


// ==========================================
// BOTÃO VOLTAR AO MENU
// ==========================================

if (botao_alpha > 0)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_alpha(botao_alpha);

    draw_set_color(c_black);

    draw_roundrect(
        botao_x - botao_largura / 2,
        botao_y - botao_altura / 2,
        botao_x + botao_largura / 2,
        botao_y + botao_altura / 2,
        false
    );

    draw_set_color(c_white);

    draw_text(botao_x, botao_y, "Voltar ao Menu");

    draw_set_alpha(1);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
