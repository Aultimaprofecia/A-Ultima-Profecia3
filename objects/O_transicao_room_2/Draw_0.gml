draw_self();

if (perto && !mensagem_aberta)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_black);

    draw_roundrect(
        x - 60,
        y - 65,
        x + 60,
        y - 25,
        false
    );

    draw_set_color(c_white);

    draw_text(
        x,
        y - 45,
        "[E] Entrar"
    );

}