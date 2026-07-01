switch(state)
{
	case playerstate.movement:
	{
		
		key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
		key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
		key_jump =  keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"));
		dashing = global.dash and mouse_check_button_pressed(mb_right);
		
	
		var move = key_right - key_left;

				hsp = move * walkspd;
				vsp = vsp + grv;

		if move != 0 
		{
			facing_dir = move;
			image_xscale = facing_dir;
			direction = point_direction(x, y, x + move, y);
		}
		if global.doublejump and candoublejump and key_jump
		{
			vsp = - 6;
			candoublejump = false;
		}
		if (place_meeting(x,y+1, [tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]) && (key_jump))
			{
				vsp = -7;
				grv = 0.3;
				candoublejump = true;
			}
		canjump -= 1;
		
		if dashing and not (already_dashing or dash_recharging)
		{
			dash_goal = x + dash_power * facing_dir;
			already_dashing = true;
		}
		if already_dashing and not dash_recharging
		{
			vsp = 0;
			grv = 0;
			
			dash_move = dash_speed * facing_dir;
			if (place_meeting(x+dash_move, y, [tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
			{
				if (dash_move != 0)
				{
					while (!place_meeting(x+sign(dash_move), y, [tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
					{
						x += sign(dash_move);
					}
				}
				dash_move = 0;
				already_dashing = false;
				dash_recharging = true;
			}
			x += dash_move;
			
			already_dashing = already_dashing and ((facing_dir > 0 and dash_goal > x) or (facing_dir < 0 and dash_goal < x));
			dash_recharging = not already_dashing;
			if not already_dashing
			{
				alarm[0] = room_speed * 0.2;
			}
		}
		
		//Horizontal Collison
			if (place_meeting(x+hsp,y,[tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
			{
				while (!place_meeting(x+sign(hsp),y,[tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
				{
					x = x + sign(hsp);
				}
					hsp = 0;
			}
			x = x + hsp;


			//Vertical Collison
			if (place_meeting(x,y+vsp,[tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
			{
				while (!place_meeting(x,y+sign(vsp),[tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]))
				{
					y = y + sign(vsp);
				}
				vsp = 0;
				dash_recharging = false;
			}
			y = y + vsp;
			if keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))
		{
			buffer_counter = buffer_max;
		}
		if buffer_counter > 0				
		{
			buffer_counter -= 1;			 
			if  canjump > 0
			{
				vsp = -12;					
				buffer_counter = 0;	      
			}
		}
		
		if (hsp != 0) image_xscale = sign(hsp);
		onground = place_meeting(x,y+1, [tilemap1, tilemap2, tilemap3, tilemap4, Olocked_door]);
		if (!onground)
		{
				if (vsp < 0)
			{
				sprite_index = spr_player_jump;
				image_speed = 1;
			}
			else
			{
				sprite_index = spr_player_fall;
				image_index = 1;
			}
			 idle = false;
			 idle_cooldown = 300;
		
		} else
		{
			if (hsp == 0)
			{
				sprite_index = spr_player_right_stationary;
					idle = true;
				idle_cooldown--;
				if (idle == true && idle_cooldown <= 0)
				{
					state = playerstate.idle;
				}
			} else 
			{
				sprite_index = spr_player_right;
				idle = false;
				idle_cooldown = 300;
			}
		}
		var in_water = (tiles != -1 && tilemap_get_at_pixel(tiles,x,y)) ||(tiles2 != -1 && tilemap_get_at_pixel(tiles2,x,y)) || (tiles3 != -1 && tilemap_get_at_pixel(tiles3,x,y));
		if (global.snorkal == true && in_water)
		{
			state = playerstate.swimming;
			
		}
		
		if   (global.snorkal == false && (tiles != -1 && tilemap_get_at_pixel(tiles,x,y)) ||(tiles2 != -1 && tilemap_get_at_pixel(tiles2,x,y)) || (tiles3 != -1 && tilemap_get_at_pixel(tiles3,x,y)))
		{
			ini_open("Checkpoint.ini")
				x = ini_read_real("player", "x", 0);
				y = ini_read_real("player", "y", 0);
				Save_Load();
				ini_close();
		}

		
		
	} break;
	
	
	case playerstate.idle:
	{
		image_speed = 1;
		sprite_index = spr_player_right_idle;
		if (image_speed > 0)
			{
				if (keyboard_check(vk_left) || keyboard_check(ord("A")) || keyboard_check(vk_right) || keyboard_check(ord("D")) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W")))
				{
					state = playerstate.movement;
					idle = false;
					idle_cooldown = 300;
				}
			}
			//Horizontal Collison
			if (place_meeting(x+hsp,y,[tilemap1, tilemap2, tilemap3, tilemap4]))
			{
				while (!place_meeting(x+sign(hsp),y,[tilemap1, tilemap2, tilemap3, tilemap4]))
				{
					x = x + sign(hsp);
				}
					hsp = 0;
			}
			x = x + hsp;


			//Vertical Collison
			if (place_meeting(x,y+vsp,[tilemap1, tilemap2, tilemap3, tilemap4]))
			{
				while (!place_meeting(x,y+sign(vsp),[tilemap1, tilemap2, tilemap3, tilemap4]))
				{
					y = y + sign(vsp);
				}
				vsp = 0;
			}
			y = y + vsp;
		
		if global.heatsuit == true
		{
			instance_destroy(Ohot_area);
		}
	} break;
	
	case playerstate.swimming:
	{
		vsp = lerp(vsp, 0, 0.1)
		sprite_index = spr_player_swim;
		grv = grv_swim;
		key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
		key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
		key_up = keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check_pressed(vk_space);
		key_down = keyboard_check(vk_down) || keyboard_check(ord("S"));
		key_jump =  keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("W"));
		
			var move = key_right - key_left;
			var swim = key_down - key_up;
			vsp = swim * swimspd;
			hsp = move * swimspd;
			
				
				
			if move != 0
		{
			facing_dir = move;
			image_xscale = facing_dir;
			direction = point_direction(x, y, x + move, y);
		}
		
		//Horizontal Collison
			if (place_meeting(x+hsp,y,[tilemap1, tilemap2, tilemap3, tilemap4]))
			{
				while (!place_meeting(x+sign(hsp),y,[tilemap1, tilemap2, tilemap3, tilemap4]))
				{
					x = x + sign(hsp);
				}
					hsp = 0;
			}
			x = x + hsp;


			//Vertical Collison
			if (place_meeting(x,y+vsp,[tilemap1, tilemap2, tilemap3, tilemap4]))
			{
				while (!place_meeting(x,y+sign(vsp),[tilemap1, tilemap2, tilemap3, tilemap4]))
				{
					y = y + sign(vsp);
				}
				vsp = 0;
			}
			y = y + vsp;
		var in_water = (tiles != -1 && tilemap_get_at_pixel(tiles,x,y)) || (tiles2 != -1 && tilemap_get_at_pixel(tiles2,x,y)) || (tiles3 != -1 && tilemap_get_at_pixel(tiles3,x,y));
		if (!in_water)
		{
			state = playerstate.movement;
			grv = 0.3;
		}
		
	} break;
	
}