// Mouse pressed on handle
if (mouse_check_button_pressed(mb_left))
{
    var handle_x = slider_x + slider_value * slider_width + handle_thickness/2;
    var handle_y = slider_y;

    if (point_in_rectangle(
        mouse_x, mouse_y,
        handle_x - handle_thickness / 2,
        handle_y - slider_height / 2,
        handle_x + handle_thickness / 2,
        handle_y + slider_height / 2
    ))
    {
        dragging = true;
    }
}
// Release mouse
if (mouse_check_button_released(mb_left))
{
    dragging = false;
}

// Update value while dragging
if (dragging)
{
    slider_value = clamp((mouse_x - slider_x) / slider_width, 0, 1);
	set_volume(slider_value)
	write_SETTINGS()
	
}