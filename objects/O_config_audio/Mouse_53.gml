
// Detectar clique nas barras

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var cx = display_get_gui_width() / 2;
var cy = display_get_gui_height() / 2;

var x1 = cx - 150;
var x2 = cx + 150;

var y1 = cy - 100;
var y2 = cy;
var y3 = cy + 100;

if (mx >= x1 - 10 && mx <= x2 + 10)
{
    if (my >= y1 - 15 && my <= y1 + 25)
        arrastando = "musica";

    else if (my >= y2 - 15 && my <= y2 + 25)
        arrastando = "efeitos";

    else if (my >= y3 - 15 && my <= y3 + 25)
        arrastando = "ambiente";
}
