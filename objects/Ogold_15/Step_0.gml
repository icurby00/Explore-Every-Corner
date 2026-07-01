if (place_meeting(x,y,Oplayer))
{
	global.gold_collected15 = 0;
	global.gold_collected = global.gold_collected + 1;
	instance_destroy(Ogold_15);
}