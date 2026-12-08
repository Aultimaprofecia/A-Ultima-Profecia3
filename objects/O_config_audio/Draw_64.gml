
// =====================================
// CONFIGURACOES DE AUDIO
// =====================================

var largura = display_get_gui_width();
var altura = display_get_gui_height();

var cx = largura / 2;
var cy = altura / 2;

// FUNDO
draw_set_alpha(0.96);
draw_set_color(make_color_rgb(8, 8, 22));
draw_rectangle(0, 0, largura, altura, false);
draw_set_alpha(1);

// MOLDURA
draw_set_color(make_color_rgb(190, 150, 75));
draw_rectangle(
    cx - 360, cy - 280,
    cx + 360, cy + 280,
    true
);

// TITULO
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

draw_text(cx, cy - 215, "CONFIGURACOES DE AUDIO");

// POSICAO DAS BARRAS
var x1 = cx - 150;
var x2 = cx + 150;

var y1 = cy - 100;
var y2 = cy;
var y3 = cy + 100;

// NOMES
draw_set_color(c_white);

draw_text(cx, y1 - 30, "MUSICA");
draw_text(cx, y2 - 30, "EFEITOS SONOROS");
draw_text(cx, y3 - 30, "AMBIENTE");

// FUNDOS DAS BARRAS
draw_set_color(make_color_rgb(55, 48, 65));

draw_rectangle(x1, y1, x2, y1 + 14, false);
draw_rectangle(x1, y2, x2, y2 + 14, false);
draw_rectangle(x1, y3, x2, y3 + 14, false);

// PREENCHIMENTOS
draw_set_color(make_color_rgb(218, 177, 85));

draw_rectangle(x1, y1, x1 + 300 * barra_musica, y1 + 14, false);
draw_rectangle(x1, y2, x1 + 300 * barra_efeitos, y2 + 14, false);
draw_rectangle(x1, y3, x1 + 300 * barra_ambiente, y3 + 14, false);

// INDICADORES
draw_set_color(c_white);

draw_circle(x1 + 300 * barra_musica, y1 + 7, 8, false);
draw_circle(x1 + 300 * barra_efeitos, y2 + 7, 8, false);
draw_circle(x1 + 300 * barra_ambiente, y3 + 7, 8, false);

// PORCENTAGENS
draw_text(cx, y1 + 35, string(round(barra_musica * 100)) + "%");
draw_text(cx, y2 + 35, string(round(barra_efeitos * 100)) + "%");
draw_text(cx, y3 + 35, string(round(barra_ambiente * 100)) + "%");

// RESTAURAR
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
