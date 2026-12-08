var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var largura = display_get_gui_width();
var altura = display_get_gui_height();

var bx = largura - 55;
var by = 55;

// ABRIR O MENU PELO BOTAO
if (!menu_audio_aberto)
{
    if (point_distance(mx, my, bx, by) <= 30)
    {
        menu_audio_aberto = true;
    }
}
else
{
    var cx = largura / 2;
    var cy = altura / 2;

    // FECHAR NO X
    if (mx >= cx + 295 && mx <= cx + 350 &&
        my >= cy - 270 && my <= cy - 220)
    {
        menu_audio_aberto = false;
        arrastando = "";
    }
    else
    {
        var x1 = cx - 150;
        var x2 = cx + 150;

        var y1 = cy - 100;
        var y2 = cy;
        var y3 = cy + 100;

        // SELECIONAR BARRAS
        if (mx >= x1 - 10 && mx <= x2 + 10)
        {
            if (my >= y1 - 15 && my <= y1 + 25)
                arrastando = "musica";

            else if (my >= y2 - 15 && my <= y2 + 25)
                arrastando = "efeitos";

            else if (my >= y3 - 15 && my <= y3 + 25)
                arrastando = "ambiente";
        }
    }
}