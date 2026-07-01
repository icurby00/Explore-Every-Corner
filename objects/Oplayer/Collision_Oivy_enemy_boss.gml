if (y + sprite_height/2) < other.y
{
	hp = hp - 1;
	
	if (hp <= 0)
	{
		instance_destroy(other);
	}
}
else if (! y + sprite_height/2) < other.y 
{
	with(Oplayer)
	{
		if (!invincible)
		{
			global.hp--
			if (global.hp > 0)
			{
				force_jump = true;
				invincible = true;
				alarm[2] = room_speed * 1;
			} else
			{
				ini_open("Checkpoint.ini")
				x = ini_read_real("player", "x", 0);
				y = ini_read_real("player", "y", 0);
				Save_Load();
				ini_close();
			}
		}
	}
}