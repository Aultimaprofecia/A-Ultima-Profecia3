var clicando = position_meeting(mouse_x, mouse_y, id)
&& mouse_check_button(mb_left);

if (clicando)
{
    image_index = 2;
}
else
{
    image_index = 0;
}
var tocando = device_mouse_check_button(0, mb_left);

if (tocando && !clicado)
{
    if (position_meeting(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), id))
    {
        keyboard_key_press(ord("E"));
    }
}

clicado = tocando;
var cam = view_camera[0];

x = camera_get_view_x(cam) + pos_original_x;
y = camera_get_view_y(cam) + pos_original_y;
