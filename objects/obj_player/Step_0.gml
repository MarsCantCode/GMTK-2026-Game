/// @description Movement (8-way), vehicle speed/sprite, and buying upgrades

// --- Buy upgrades (press 1 for scooter, 2 for van) ---
if (keyboard_check_pressed(ord("1")) && vehicle < 1 && money >= price_scooter) {
    money  -= price_scooter;
    vehicle = 1;
}
if (keyboard_check_pressed(ord("2")) && vehicle < 2 && money >= price_van) {
    money  -= price_van;
    vehicle = 2;
}

// --- Read input (arrows or WASD) ---
var _h = keyboard_check(vk_right) - keyboard_check(vk_left)
       + keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _v = keyboard_check(vk_down)  - keyboard_check(vk_up)
       + keyboard_check(ord("S")) - keyboard_check(ord("W"));
_h = clamp(_h, -1, 1);
_v = clamp(_v, -1, 1);

// --- Speed for the current tier ---
var _spd = spd_list[vehicle];

// --- Move (diagonals normalised so they aren't faster) ---
if (_h != 0 || _v != 0) {
    var _dir = point_direction(0, 0, _h, _v);
	
	if place_meeting(x + lengthdir_x(_spd, _dir), y + lengthdir_y(_spd, _dir), collision_map) {
		exit
	}
	if (vehicle) {
		if place_meeting(x + lengthdir_x(_spd, _dir), y + lengthdir_y(_spd, _dir), collision_map_stairs) {
			exit
		}
	}
	if (vehicle > 1) {
		if !place_meeting(x + lengthdir_x(_spd, _dir), y + lengthdir_y(_spd, _dir), collision_map_road) {
			exit
		}
	}
    x += lengthdir_x(_spd, _dir);
    y += lengthdir_y(_spd, _dir);

    if (vehicle) {
		// Vehicle sprites are drawn facing up, so rotate to the move direction
        image_xscale = 1
		// Flip upside down rotations
		image_yscale = ((270 + _dir) % 360 <= 90)*-2 + 1;
        image_angle  = _dir;
	} else {
		// Person: stay upright, just flip to face left/right
        image_angle = 0;
        if (_h != 0) image_xscale = -_h;
	}
}

// --- Swap to the sprite for this tier ---
sprite_index = spr_by_tier[vehicle];

// --- Stay inside the room ---
x = clamp(x, 0, room_width);
y = clamp(y, 0, room_height);
