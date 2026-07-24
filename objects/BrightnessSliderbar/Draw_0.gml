// Draw slider bar
draw_set_color(c_maroon);
draw_rectangle(
    BRIGHTNESS_slider_x,
    BRIGHTNESS_slider_y - BRIGHTNESS_slider_height / 2,
    BRIGHTNESS_slider_x + BRIGHTNESS_slider_width,
    BRIGHTNESS_slider_y + BRIGHTNESS_slider_height / 2,
    false
);

// Draw filled portion
draw_set_color(c_orange);
draw_rectangle(
    BRIGHTNESS_slider_x,
    BRIGHTNESS_slider_y - BRIGHTNESS_slider_height / 2,
    BRIGHTNESS_slider_x + BRIGHTNESS_slider_value * BRIGHTNESS_slider_width,
    BRIGHTNESS_slider_y + BRIGHTNESS_slider_height / 2,
    false
);

// Draw handle
draw_set_color(c_red);
draw_rectangle(
	BRIGHTNESS_slider_x + BRIGHTNESS_slider_value * BRIGHTNESS_slider_width - BRIGHTNESS_handle_thickness/2,
	BRIGHTNESS_slider_y - BRIGHTNESS_slider_height/2,
	BRIGHTNESS_slider_x + BRIGHTNESS_slider_value * BRIGHTNESS_slider_width + BRIGHTNESS_handle_thickness,
	BRIGHTNESS_slider_y + BRIGHTNESS_slider_height/2,
	false
)
/*draw_circle(
    slider_x + slider_value * slider_width,
    slider_y,
    handle_radius,
    false
);*/

// Display value
draw_set_color(c_white);
draw_text(BRIGHTNESS_slider_x, BRIGHTNESS_slider_y + 25, "Brightness: " + string(round(BRIGHTNESS_slider_value * 100)) + "%");
