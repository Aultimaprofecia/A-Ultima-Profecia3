if (position_meeting(mouse_x, mouse_y, id)
&& mouse_check_button(mb_left))
{
    image_index = 2;
}
else
{
    image_index = 0;
}

global.botao_w = position_meeting(mouse_x, mouse_y, id)
&& mouse_check_button(mb_left);
image_index = global.botao_w ? 2 : 0;
var cam = view_camera[0];

x = camera_get_view_x(cam) + pos_original_x;
y = camera_get_view_y(cam) + pos_original_y;
