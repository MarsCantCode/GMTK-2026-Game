/// @description HUD: money, current vehicle, and upgrade prompts

var _names = ["On Foot", "Scooter", "Van"];

draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_black);
draw_text(17, 17, "$" + string(money));
draw_text(17, 37, "Vehicle: " + _names[vehicle]);
draw_set_color(c_white);
draw_text(16, 16, "$" + string(money));
draw_text(16, 36, "Vehicle: " + _names[vehicle]);

// Upgrade hints
draw_set_color(c_yellow);
var _yy = 64;
if (!vehicle) {
    draw_text(16, _yy, "[1] Buy Scooter  $" + string(price_scooter));
    _yy += 20;
}
if (vehicle != 2) {
    draw_text(16, _yy, "[2] Buy Van  $" + string(price_van));
    _yy += 20;
}

draw_set_color(c_white);
draw_text(16, _yy, "Move: Arrows / WASD");

draw_set_color(c_white);

// Debug movedir
draw_text(1200, 16, $"{round(x)}, {round(y)}");
