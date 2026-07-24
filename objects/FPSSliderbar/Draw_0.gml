// Draw slider bar
draw_set_color(c_maroon);
draw_rectangle(
    FPS_slider_x,
    FPS_slider_y - FPS_slider_height / 2,
    FPS_slider_x + FPS_slider_width,
    FPS_slider_y + FPS_slider_height / 2,
    false
);

// Draw filled portion
draw_set_color(c_orange);
draw_rectangle(
    FPS_slider_x,
    FPS_slider_y - FPS_slider_height / 2,
    FPS_slider_x + FPS_slider_value/240 * FPS_slider_width,
    FPS_slider_y + FPS_slider_height / 2,
    false
);

// Draw handle
draw_set_color(c_red);
draw_rectangle(
	FPS_slider_x + FPS_slider_value/240 * FPS_slider_width - FPS_handle_thickness/2,
	FPS_slider_y - FPS_slider_height/2,
	FPS_slider_x + FPS_slider_value/240 * FPS_slider_width + FPS_handle_thickness,
	FPS_slider_y + FPS_slider_height/2,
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
draw_text(FPS_slider_x, FPS_slider_y + 25, "FPS: " + string(max(round(FPS_slider_value),1)) + " FPS");
