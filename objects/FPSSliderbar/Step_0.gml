// Mouse pressed on handle
if (mouse_check_button_pressed(mb_left))
{
    var FPS_handle_x = FPS_slider_x + FPS_slider_value/240 * FPS_slider_width + FPS_handle_thickness/2;
    var FPS_handle_y = FPS_slider_y;

    if (point_in_rectangle(
        mouse_x, mouse_y,
        FPS_handle_x - FPS_handle_thickness / 2,
        FPS_handle_y - FPS_slider_height / 2,
        FPS_handle_x + FPS_handle_thickness / 2,
        FPS_handle_y + FPS_slider_height / 2
    ))
    {
        FPS_dragging = true;
    }
}

// Release mouse
if (mouse_check_button_released(mb_left))
{
    FPS_dragging = false;
}

// Update value while dragging
if (FPS_dragging)
{
    FPS_slider_value = max(5,clamp((mouse_x - FPS_slider_x) / FPS_slider_width, 0, 5) * 240);
	set_fps(FPS_slider_value)
	write_SETTINGS()
	
}