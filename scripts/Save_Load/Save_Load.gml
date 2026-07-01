function Save_Load(){
ini_open("Checkpoint.ini")
global.hp = ini_read_real("player","playerhp",3);
global.doublejump = ini_read_real("player", "playerdouble", false);
global.dash = ini_read_real("player","playerdash",false);
global.snorkal = ini_read_real("player","playersnorkel",false);
global.icesuit = ini_read_real("player","playerice",false);
global.heatsuit = ini_read_real("player","playerheat",false);
global.gold_collected = ini_read_real("player","playercollect", 0);
global.gold_collected1 = ini_read_real("gold","gold1",1);
global.gold_collected2 = ini_read_real("gold","gold2",1);
global.gold_collected3 = ini_read_real("gold","gold3",1);
global.gold_collected4 = ini_read_real("gold","gold4",1);
global.gold_collected5 = ini_read_real("gold","gold5",1);
global.gold_collected6 = ini_read_real("gold","gold6",1);
global.gold_collected7 = ini_read_real("gold","gold7",1);
global.gold_collected8 = ini_read_real("gold","gold8",1);
global.gold_collected9 = ini_read_real("gold","gold9",1);
global.gold_collected10 = ini_read_real("gold","gold10",1);
global.gold_collected11 = ini_read_real("gold","gold11",1);
global.gold_collected12 = ini_read_real("gold","gold12",1);
global.gold_collected13 = ini_read_real("gold","gold13",1);
global.gold_collected14 = ini_read_real("gold","gold14",1);
global.gold_collected15 = ini_read_real("gold","gold15",1);
global.gold_collected16 = ini_read_real("gold","gold16",1);
global.gold_collected17 = ini_read_real("gold","gold17",1);
global.gold_collected18 = ini_read_real("gold","gold18",1);
global.gold_collected19 = ini_read_real("gold","gold19",1);
global.gold_collected20 = ini_read_real("gold","gold20",1);
global.gold_collected21 = ini_read_real("gold","gold21",1);
global.gold_collected22 = ini_read_real("gold","gold22",1);
global.gold_collected23 = ini_read_real("gold","gold23",1);
global.gold_collected24 = ini_read_real("gold","gold24",1);
global.gold_collected25 = ini_read_real("gold","gold25",1);
global.gold_collected26 = ini_read_real("gold","gold26",1);
global.gold_collected27 = ini_read_real("gold","gold27",1);
global.gold_collected28 = ini_read_real("gold","gold28",1);
global.gold_collected29 = ini_read_real("gold","gold29",1);
global.gold_collected30 = ini_read_real("gold","gold30",1);
global.gold_collected31 = ini_read_real("gold","gold31",1);
global.gold_collected32 = ini_read_real("gold","gold32",1);
global.gold_collected33 = ini_read_real("gold","gold33",1);
global.gold_collected34 = ini_read_real("gold","gold34",1);
global.gold_collected35 = ini_read_real("gold","gold35",1);
global.gold_collected36 = ini_read_real("gold","gold36",1);
global.gold_collected37 = ini_read_real("gold","gold37",1);
global.gold_collected38 = ini_read_real("gold","gold38",1);
global.gold_collected39 = ini_read_real("gold","gold39",1);
global.gold_collected40 = ini_read_real("gold","gold40",1);
global.gold_collected41 = ini_read_real("gold","gold41",1);
global.gold_collected42 = ini_read_real("gold","gold42",1);
global.gold_collected43 = ini_read_real("gold","gold43",1);
global.gold_collected44 = ini_read_real("gold","gold44",1);
global.gold_collected45 = ini_read_real("gold","gold45",1);

ini_close();
}
function Save(){
ini_open("Save.ini")
global.hp = ini_read_real("player","playerhp",3);
global.doublejump = ini_read_real("player", "playerdouble", false);
global.dash = ini_read_real("player","playerdash",false);
global.snorkal = ini_read_real("player","playersnorkel",false);
global.icesuit = ini_read_real("player","playerice",false);
global.heatsuit = ini_read_real("player","playerheat",false);
global.gold_collected = ini_read_real("player","playercollect", 0);
global.currentroom = ini_read_real("room", "room", rm_wood_hub);
global.gold_collected1 = ini_read_real("gold","gold1",1);
global.gold_collected2 = ini_read_real("gold","gold2",1);
global.gold_collected3 = ini_read_real("gold","gold3",1);
global.gold_collected4 = ini_read_real("gold","gold4",1);
global.gold_collected5 = ini_read_real("gold","gold5",1);
global.gold_collected6 = ini_read_real("gold","gold6",1);
global.gold_collected7 = ini_read_real("gold","gold7",1);
global.gold_collected8 = ini_read_real("gold","gold8",1);
global.gold_collected9 = ini_read_real("gold","gold9",1);
global.gold_collected10 = ini_read_real("gold","gold10",1);
global.gold_collected11 = ini_read_real("gold","gold11",1);
global.gold_collected12 = ini_read_real("gold","gold12",1);
global.gold_collected13 = ini_read_real("gold","gold13",1);
global.gold_collected14 = ini_read_real("gold","gold14",1);
global.gold_collected15 = ini_read_real("gold","gold15",1);
global.gold_collected16 = ini_read_real("gold","gold16",1);
global.gold_collected17 = ini_read_real("gold","gold17",1);
global.gold_collected18 = ini_read_real("gold","gold18",1);
global.gold_collected19 = ini_read_real("gold","gold19",1);
global.gold_collected20 = ini_read_real("gold","gold20",1);
global.gold_collected21 = ini_read_real("gold","gold21",1);
global.gold_collected22 = ini_read_real("gold","gold22",1);
global.gold_collected23 = ini_read_real("gold","gold23",1);
global.gold_collected24 = ini_read_real("gold","gold24",1);
global.gold_collected25 = ini_read_real("gold","gold25",1);
global.gold_collected26 = ini_read_real("gold","gold26",1);
global.gold_collected27 = ini_read_real("gold","gold27",1);
global.gold_collected28 = ini_read_real("gold","gold28",1);
global.gold_collected29 = ini_read_real("gold","gold29",1);
global.gold_collected30 = ini_read_real("gold","gold30",1);
global.gold_collected31 = ini_read_real("gold","gold31",1);
global.gold_collected32 = ini_read_real("gold","gold32",1);
global.gold_collected33 = ini_read_real("gold","gold33",1);
global.gold_collected34 = ini_read_real("gold","gold34",1);
global.gold_collected35 = ini_read_real("gold","gold35",1);
global.gold_collected36 = ini_read_real("gold","gold36",1);
global.gold_collected37 = ini_read_real("gold","gold37",1);
global.gold_collected38 = ini_read_real("gold","gold38",1);
global.gold_collected39 = ini_read_real("gold","gold39",1);
global.gold_collected40 = ini_read_real("gold","gold40",1);
global.gold_collected41 = ini_read_real("gold","gold41",1);
global.gold_collected42 = ini_read_real("gold","gold42",1);
global.gold_collected43 = ini_read_real("gold","gold43",1);
global.gold_collected44 = ini_read_real("gold","gold44",1);
global.gold_collected45 = ini_read_real("gold","gold45",1);

ini_close();
}

function DrawSetText(){
///	@desc DrawSetText(colour,font,halign,valign)
///	@desc colour
///	@desc font
///	@desc halign
/// @desc valign
	
draw_set_color(argument0);
draw_set_font(argument1);
draw_set_halign(argument2);
draw_set_valign(argument3);
}