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
global.botao_dash_baixo = position_meeting(mouse_x, mouse_y, O_right)
&& mouse_check_button(mb_left);
var cam = view_camera[0];

x = camera_get_view_x(cam) + pos_original_x;
y = camera_get_view_y(cam) + pos_original_y;