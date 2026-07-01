hp = global.hp;
hsp = 0;
vsp = 0;
grv = 0.3;
walkspd = 4;
buffer_counter = 0;
buffer_max = 5;
facing_dir = 1;
direction = 0;
canjump = 0;
idle = false;
idle_cooldown = 300;


//Swimming
grv_swim = 0;
swimspd = 4;
//dashing
already_dashing = false;
dash_speed = 25;
dash_power = 200;
dash_move = 0;
dash_recharging = false;
invincible = false;
force_jump = false;
//double jump
candoublejump = false;

GroundId1 = layer_get_id("Tiles_1")
tilemap1  = layer_tilemap_get_id(GroundId1);
GroundId2 = layer_get_id("Tiles_2");
tilemap2 = layer_tilemap_get_id(GroundId2);
GroundId3 = layer_get_id("Tiles_3")
tilemap3  = layer_tilemap_get_id(GroundId3);
GroundId4 = layer_get_id("Tiles_4");
tilemap4 = layer_tilemap_get_id(GroundId4);
layerID = layer_get_id("Water");
tiles = layer_tilemap_get_id(layerID);

layerID2 = layer_get_id("Ice_water");
tiles2 = layer_tilemap_get_id(layerID2);

layerID3 = layer_get_id("Dirty_water");
tiles3 = layer_tilemap_get_id(layerID3);

state = playerstate.movement;

