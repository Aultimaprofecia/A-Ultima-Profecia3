
 // ==========================================
 // CONTROLE DO FINAL
 // ==========================================

// Esperar 3 segundos
tempo = room_speed * 3;

// 0 = esperando
// 1 = escurecendo
// 2 = reproduzindo e revelando a sprite
// 3 = aguardando após a animação
// 4 = botão

estado = 0;


// ==========================================
// ESCURECIMENTO
// ==========================================

escurecer = 0;


// ==========================================
// ANIMAÇÃO DE ENCERRAMENTO
// ==========================================

quadro_atual = 0;

total_quadros = sprite_get_number(Sprite140);

// Velocidade da animação
velocidade_animacao = 0.2;


// ==========================================
// BOTÃO
// ==========================================

botao_alpha = 0;

botao_x = display_get_gui_width() / 2;
botao_y = display_get_gui_height() / 2 + 220;

botao_largura = 240;
botao_altura = 60;
