// Box
draw_set_color(c_white);
draw_rectangle(
    S_fullscreen_x,
    S_fullscreen_y,
    S_fullscreen_x + S_fullscreen_size,
    S_fullscreen_y + S_fullscreen_size,
    true
);

// Check mark
if (S_fullscreen_enabled)
{
    draw_line_width(
        S_fullscreen_x + 5,
        S_fullscreen_y + 12,
        S_fullscreen_x + 10,
        S_fullscreen_y + 18,
		3
    );

    draw_line_width(
        S_fullscreen_x + 10,
        S_fullscreen_y + 18,
        S_fullscreen_x + 19,
        S_fullscreen_y + 5,
		3
    );
}

// Label
draw_text(
    S_fullscreen_x + S_fullscreen_size + 10,
    S_fullscreen_y + 4,
    "Fullscreen"
);