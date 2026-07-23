/// @description Player setup: vehicle tiers, speeds, money

// Vehicle tier: 0 = on foot, 1 = scooter, 2 = van
vehicle = 0;

// Debug starting cash so you can immediately buy both upgrades and test them.
money = 500;

// Top speed (pixels/step) per tier. Van is fastest, foot is slowest.
spd_foot    = 2.0;
spd_scooter = 4.5;
spd_van     = 6.5;

// Sprite per tier (foot = person, scooter = car, van = delivery van)
spr_by_tier = [spr_player_foot, spr_player_scooter, spr_player_van];

// Upgrade prices
price_scooter = 100;
price_van     = 300;

sprite_index = spr_player_foot;
image_speed  = 0;
image_angle  = 0;
