function set_fps(value)
{
    global.fps_limit = value;
    game_set_speed(value, gamespeed_fps);
}
function load_SETTINGS() {
	ini_open("settings.ini");

	global.master_volume = ini_read_real("Audio", "Volume", 1);

	global.brightness = ini_read_real("Video", "Brightness", 1);

	global.fps_limit = max(ini_read_real("Video", "FPS", 60),5);

	global.fullscreen = ini_read_real("Video", "Fullscreen", 0);

	ini_close();

	audio_master_gain(global.master_volume);
	window_set_fullscreen(global.fullscreen);
	game_set_speed(global.fps_limit, gamespeed_fps);
}
function write_SETTINGS() {
	ini_open("settings.ini");

	ini_write_real("Audio", "Volume", global.master_volume);
	ini_write_real("Video", "Brightness", global.brightness);
	ini_write_real("Video", "FPS", max(global.fps_limit,5));
	ini_write_real("Video", "Fullscreen", global.fullscreen);

	ini_close();
	Settings_INIT()
}
function set_volume(value)
{
    global.master_volume = clamp(value, 0, 1);
    audio_master_gain(global.master_volume);
}
function set_brightness(value) {
	global.brightness = value;
}
function toggle_fullscreen()
{
    global.fullscreen = !global.fullscreen;
    window_set_fullscreen(global.fullscreen);
}
function brightnessdraw() {
	var alpha = 1 - global.brightness;
	draw_set_alpha(alpha);
	draw_set_color(c_black);
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
	draw_set_alpha(1);
}
function Settings_INIT(){
	load_SETTINGS()
}
Settings_INIT()