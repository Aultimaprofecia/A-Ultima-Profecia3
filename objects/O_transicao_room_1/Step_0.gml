var distancia = point_distance(x, y, O_pai.x, O_pai.y);

perto = distancia < 40;


// ==========================================
// FECHAR MENSAGEM
// ==========================================

if (mensagem_aberta)
{
    if (keyboard_check_pressed(ord("E")))
    {
        mensagem_aberta = false;
        mensagem = "";
    }
}
else
{
    // ======================================
    // INTERAÇÃO COM A PORTA
    // ======================================

    if (perto)
    {
        // ENTRAR
        if (keyboard_check_pressed(ord("E")))
        {
            var mais_proximo = instance_nearest(
                O_pai.x,
                O_pai.y,
                O_transicao_room_1
            );

            if (mais_proximo == id)
            {
                if (
                    global.pergaminhos >= 10 &&
                    global.madeiras_coletadas >= 15
                )
                {
                    array_push(global.historico_rooms, room);
                    room_goto(RM_Biblioteca);
                }
                else
                {
                    mensagem = "Voce ainda nao coletou todos os itens do objetivo.";
                    mensagem_aberta = true;
                }
            }
        }

	}
}