vsp = vsp + grv;
	// collide
// collide
if (hsp != 0 && (place_meeting(x+hsp,y,[ground1, ground2, ground3, ground4]) or (place_meeting(x+hsp,y,Oenemy_block))))
{
	while (hsp != 0 &&  (!place_meeting(x+sign(hsp),y,[ground1, ground2, ground3, ground4]) and (!place_meeting(x+sign(hsp),y,Oenemy_block))))
	{
		x = x + sign(hsp);
	}
	hsp = -hsp;
}
x = x + hsp;


//Vertical Collison
if (vsp != 0 && place_meeting(x,y+vsp,[ground1, ground2, ground3, ground4]))
{
	while (vsp != 0 && (!place_meeting(x,y+sign(vsp),[ground1, ground2, ground3, ground4])))
	{
		y = y + sign(vsp);
	}
	vsp = 0;
}
y = y + vsp;

if (hsp != 0 ) image_xscale = sign(hsp);