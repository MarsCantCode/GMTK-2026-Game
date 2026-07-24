// Draw slider bar
draw_set_color(c_maroon);
draw_rectangle(
    slider_x,
    slider_y - slider_height / 2,
    slider_x + slider_width,
    slider_y + slider_height / 2,
    false
);

// Draw filled portion
draw_set_color(c_orange);
draw_rectangle(
    slider_x,
    slider_y - slider_height / 2,
    slider_x + slider_value * slider_width,
    slider_y + slider_height / 2,
    false
);

// Draw handle
draw_set_color(c_red);
draw_rectangle(
	slider_x + slider_value * slider_width - handle_thickness/2,
	slider_y - slider_height/2,
	slider_x + slider_value * slider_width + handle_thickness,
	slider_y + slider_height/2,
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
draw_text(slider_x, slider_y + 25, "Volume: " + string(round(slider_value * 100)) + "%");
