switch (button_id)
{
	case 0:
		Opause_controller.paused = false;
		Opause_controller.update_pause();
		
	
	break;
	
	case 1:
		layer_set_visible("Pause_Layer", false);
		layer_set_visible("Guide", true); 
		
	
	break;
	
	case 2:
	Opause_controller.paused = false;
	Opause_controller.update_pause();
	room_goto(Title_room);
		instance_destroy(Oplayer);
		
		
	
	case 3:
		layer_set_visible("Pause_Layer", true);
		layer_set_visible("Guide", false);
	break;
}