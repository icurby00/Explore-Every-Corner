if (place_meeting(x,y,Oplayer))
{
	sprite_index = spr_save_saved;
	
	global.currentroom = room;
	
	ini_open("Save.ini")
	ini_write_real("player", "x", other.x);
	ini_write_real("player", "y", other.y);
	ini_write_real("player","playerhp",global.hp);
	ini_write_real("player", "playerdouble", global.doublejump);
	ini_write_real("player","playerdash",global.dash);
	ini_write_real("player","playersnorkel",global.snorkal);
	ini_write_real("player","playerice",global.icesuit);
	ini_write_real("player","playerheat",global.heatsuit);
	ini_write_real("player","playercollect", global.gold_collected);
	ini_write_real("room","room",global.currentroom);
	ini_write_real("gold","gold1",global.gold_collected1);
	ini_write_real("gold","gold2",global.gold_collected2);
	ini_write_real("gold","gold3",global.gold_collected3);
	ini_write_real("gold","gold4",global.gold_collected4);
	ini_write_real("gold","gold5",global.gold_collected5);
	ini_write_real("gold","gold6",global.gold_collected6);
	ini_write_real("gold","gold7",global.gold_collected7);
	ini_write_real("gold","gold8",global.gold_collected8);
	ini_write_real("gold","gold9",global.gold_collected9);
	ini_write_real("gold","gold10",global.gold_collected10);
	ini_write_real("gold","gold11",global.gold_collected11);
	ini_write_real("gold","gold12",global.gold_collected12);
	ini_write_real("gold","gold13",global.gold_collected13);
	ini_write_real("gold","gold14",global.gold_collected14);
	ini_write_real("gold","gold15",global.gold_collected15);
	ini_write_real("gold","gold16",global.gold_collected16);
	ini_write_real("gold","gold17",global.gold_collected17);
	ini_write_real("gold","gold18",global.gold_collected18);
	ini_write_real("gold","gold19",global.gold_collected19);
	ini_write_real("gold","gold20",global.gold_collected20);
	ini_write_real("gold","gold21",global.gold_collected21);
	ini_write_real("gold","gold22",global.gold_collected22);
	ini_write_real("gold","gold23",global.gold_collected23);
	ini_write_real("gold","gold24",global.gold_collected24);
	ini_write_real("gold","gold25",global.gold_collected25);
	ini_write_real("gold","gold26",global.gold_collected26);
	ini_write_real("gold","gold27",global.gold_collected27);
	ini_write_real("gold","gold28",global.gold_collected28);
	ini_write_real("gold","gold29",global.gold_collected29);
	ini_write_real("gold","gold30",global.gold_collected30);
	ini_write_real("gold","gold31",global.gold_collected31);
	ini_write_real("gold","gold32",global.gold_collected32);
	ini_write_real("gold","gold33",global.gold_collected33);
	ini_write_real("gold","gold34",global.gold_collected34);
	ini_write_real("gold","gold35",global.gold_collected35);
	ini_write_real("gold","gold36",global.gold_collected36);
	ini_write_real("gold","gold37",global.gold_collected37);
	ini_write_real("gold","gold38",global.gold_collected38);
	ini_write_real("gold","gold39",global.gold_collected39);
	ini_write_real("gold","gold40",global.gold_collected40);
	ini_write_real("gold","gold41",global.gold_collected41);
	ini_write_real("gold","gold42",global.gold_collected42);
	ini_write_real("gold","gold43",global.gold_collected43);
	ini_write_real("gold","gold44",global.gold_collected44);
	ini_write_real("gold","gold45",global.gold_collected45);
	ini_close();
} else
{
	sprite_index = spr_save;
}