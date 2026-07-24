// Mouse pressed on handle
if (mouse_check_button_pressed(mb_left))
{
    var BRIGHTNESS_handle_x = BRIGHTNESS_slider_x + BRIGHTNESS_slider_value * BRIGHTNESS_slider_width + BRIGHTNESS_handle_thickness/2;
    var BRIGHTNESS_handle_y = BRIGHTNESS_slider_y;

    if (point_in_rectangle(
        mouse_x, mouse_y,
        BRIGHTNESS_handle_x - BRIGHTNESS_handle_thickness / 2,
        BRIGHTNESS_handle_y - BRIGHTNESS_slider_height / 2,
        BRIGHTNESS_handle_x + BRIGHTNESS_handle_thickness / 2,
        BRIGHTNESS_handle_y + BRIGHTNESS_slider_height / 2
    ))
    {
        BRIGHTNESS_dragging = true;
    }
}

// Release mouse
if (mouse_check_button_released(mb_left))
{
    BRIGHTNESS_dragging = false;
}

// Update value while dragging
if (BRIGHTNESS_dragging)
{
    BRIGHTNESS_slider_value = clamp((mouse_x - BRIGHTNESS_slider_x) / BRIGHTNESS_slider_width, 0, 1);
	set_brightness(BRIGHTNESS_slider_value)
	write_SETTINGS()
}