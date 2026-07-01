if room_exists(target_room)
{
	other.x = target_x;
	other.y = target_y;
	other.dashing = false;
	other.already_dashing = false;
	room_goto(target_room);
}