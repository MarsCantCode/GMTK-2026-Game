var dt = delta_time / 1000000;
var spawn_chance = global.spawn_frequency * dt;

if (random(1) < spawn_chance) {
    instance_create_layer(x, y, "Instances", obj_npc_customer);
}