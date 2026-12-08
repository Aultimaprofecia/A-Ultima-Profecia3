
// =====================================
// BOTAO FIXO DE CONFIGURACOES
// =====================================

var largura = display_get_gui_width();
var altura = display_get_gui_height();

var bx = largura - 55;
var by = 55;

// BOTAO DE ENGRANAGEM
draw_set_alpha(0.9);
draw_set_color(make_color_rgb(25, 22, 40));
draw_circle(bx, by, 27, false);

draw_set_alpha(1);
draw_set_color(make_color_rgb(218, 177, 85));
draw_circle(bx, by, 27, true);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text(bx, by, "⚙");

// =====================================
// JANELA DE CONFIGURACOES
// =====================================

if (menu_audio_aberto)
{
    var cx = largura / 2;
    var cy = altura / 2;

    // Fundo escuro
    draw_set_alpha(0.75);
    draw_set_color(c_black);
    draw_rectangle(0, 0, largura, altura, false);

    // Painel
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(15, 13, 32));
    draw_rectangle(cx - 360, cy - 280, cx + 360, cy + 280, false);

    // Moldura dourada
    draw_set_color(make_color_rgb(218, 177, 85));
    draw_rectangle(cx - 360, cy - 280, cx + 360, cy + 280, true);

    // Titulo
    draw_set_color(c_white);
    draw_text(cx, cy - 215, "CONFIGURACOES DE AUDIO");

    // Botao fechar
    draw_set_color(make_color_rgb(218, 177, 85));
    draw_text(cx + 320, cy - 245, "X");

    // Nomes
    draw_set_color(c_white);
    draw_text(cx, cy - 130, "MUSICA");
    draw_text(cx, cy - 30, "EFEITOS SONOROS");
    draw_text(cx, cy + 70, "AMBIENTE");

    var x1 = cx - 150;
    var x2 = cx + 150;

    var y1 = cy - 100;
    var y2 = cy;
    var y3 = cy + 100;

    // Fundos das barras
    draw_set_color(make_color_rgb(55, 48, 65));

    draw_rectangle(x1, y1, x2, y1 + 14, false);
    draw_rectangle(x1, y2, x2, y2 + 14, false);
    draw_rectangle(x1, y3, x2, y3 + 14, false);

    // Preenchimentos
    draw_set_color(make_color_rgb(218, 177, 85));

    draw_rectangle(x1, y1, x1 + 300 * global.volume_musica, y1 + 14, false);
    draw_rectangle(x1, y2, x1 + 300 * global.volume_efeitos, y2 + 14, false);
    draw_rectangle(x1, y3, x1 + 300 * global.volume_ambiente, y3 + 14, false);

    // Indicadores
    draw_set_color(c_white);

    draw_circle(x1 + 300 * global.volume_musica, y1 + 7, 8, false);
    draw_circle(x1 + 300 * global.volume_efeitos, y2 + 7, 8, false);
    draw_circle(x1 + 300 * global.volume_ambiente, y3 + 7, 8, false);

    // Porcentagens
    draw_text(cx, y1 + 35, string(round(global.volume_musica * 100)) + "%");
    draw_text(cx, y2 + 35, string(round(global.volume_efeitos * 100)) + "%");
    draw_text(cx, y3 + 35, string(round(global.volume_ambiente * 100)) + "%");
}

// Restaurar desenho
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
