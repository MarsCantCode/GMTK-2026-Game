if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(
        mouse_x, mouse_y,
        S_fullscreen_x,
        S_fullscreen_y,
        S_fullscreen_x + S_fullscreen_size,
        S_fullscreen_y + S_fullscreen_size
    ))
    {
		toggle_fullscreen()
		S_fullscreen_enabled = window_get_fullscreen();
        write_SETTINGS();
    }
}