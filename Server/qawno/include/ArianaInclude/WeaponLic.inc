#if defined _WEAPON_LIC_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _WEAPON_LIC_BY_MAMAD_PERSIAN_INC

#define WEAPON_LIC_FEE 400
//new IndexPlaceWeaponLic;
new WorldPlaceWeaponLic;
new WPO[3];
stock LoadWeaponLicSystem(){
    new indexid = AddPlace(-2093.601318, -2464.809814, 30.625000, 143.0, 301.704101, -75.168151, 1001.515625, 180.0, 4, INT_TYPE_GUN_TRAINING);
    if(indexid == -1) return print("[Error] dar load kardane systeme weapon lic");
    //IndexPlaceWeaponLic = indexid;
    WorldPlaceWeaponLic = GetWorldPlace(indexid);
    CreateDynamicPickup(1581, 1, 295.702056, -58.774757, 1001.275625, WorldPlaceWeaponLic, 4, -1, 100.0);
    Create3DTextLabel("To obtain a weapon license\nuse /exam\nExam fee: {1A7936}$%d", 0x70D8F8FF, 295.702056, -58.774757, 1001.275625, 5.0, WorldPlaceWeaponLic, true, WEAPON_LIC_FEE);
    CreateDynamicObject(8656, 329.709, -64.354, 1001.015, 0.000, 0.000, 0.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(8656, 327.809, -64.554, 1000.115, 0.000, 0.000, 0.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(2165, 294.950, -57.506, 1000.485, 0.000, 0.000, -109.999, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(1714, 293.722, -57.578, 1000.515, 0.000, 0.000, 49.999, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    WPO[0] = CreateDynamicObject(19315, 329.841, -56.893, 1002.615, 0.000,0.000, -90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    WPO[1] = CreateDynamicObject(19315, 328.041, -71.793, 1001.715, 0.000,0.000, 90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    WPO[2] = CreateDynamicObject(19315, 326.341, -56.893, 1001.015, 0.000,0.000, -90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    return 1;
}
new bool:ObjectWepLicMov, bool:StopedObjectWepLicMove;
stock StartObjectWepLicMoved() return StopedObjectWepLicMove = false, ObjectWepLicMoved();
stock StopObjectWepLicMove() return StopedObjectWepLicMove = true;
#define SPEED_MOVE_WEP_LIC_OBJECT 3.5
stock ObjectWepLicMoved(){
    if(StopedObjectWepLicMove) return 1;
    if(!ObjectWepLicMov){
        MoveDynamicObject(WPO[0], 329.841, -71.693, 1002.615, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, -90.000);
        MoveDynamicObject(WPO[1], 328.041, -56.893, 1001.715, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, 90.000);
        MoveDynamicObject(WPO[2], 326.341, -71.693, 1001.015, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, -90.000);
        ObjectWepLicMov = true;
    }else{
        MoveDynamicObject(WPO[0], 329.841, -56.893, 1002.615, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, -90.000);
        MoveDynamicObject(WPO[1], 328.041, -71.793, 1001.715, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, 90.000);
        MoveDynamicObject(WPO[2], 326.341, -56.893, 1001.015, SPEED_MOVE_WEP_LIC_OBJECT, 0.000, 0.000, -90.000);
        ObjectWepLicMov = false;
    }return 1;
}
stock ObjectWepLicShootet(playerid){
    return 1;
}
stock StartTestWeaponLicens(playerid, Token){
    new Level = GetPlayerPlevel(playerid);
	if(Level < 3) return SendPM(playerid, PMError, "Baraye in mojavez, levele shoma bayad hadeaghal 3 bashad", "For this license, your level must be at least 3", Token);
    CheckPlayerMoneyForBuyAndSendError(playerid, WEAPON_LIC_FEE, Token);
    new LIC = GetPlayerPweaponlic(playerid);
    if(LIC >= 0 && LIC <= 10){
        new PlayerText:ExamLicTd = CreatePlayerTextDraw(playerid, 297.0, 370.0, "~y~0~w~/100"); PlayerTextDrawFont(playerid, ExamLicTd, TEXT_DRAW_FONT_1); PlayerTextDrawLetterSize(playerid, ExamLicTd, 0.6, 3.5); PlayerTextDrawColour(playerid, ExamLicTd, 0xFFFFFFFF); PlayerTextDrawSetOutline(playerid, ExamLicTd, 1); PlayerTextDrawSetProportional(playerid, ExamLicTd, true); PlayerTextDrawSetShadow(playerid, ExamLicTd, true);
		PlayerTextDrawShow(playerid, ExamLicTd);
        SetInt(playerid, ExamCpNumTd, _:ExamLicTd);
	}else if(LIC > 10){
        SendPM(playerid, PMError, "Shoma dar hale hazer mojaveze aslahe darid, baraye tamdide an zamane enghezaye an bayad hadeaghal 10 saat bashad", "You currently hold a weapon license, The expiration period must be 10 hours for you to be able to extend it", Token);
	}else if(LIC < 0){
		new MSG1[80], MSG2[70];
		format(MSG1, sizeof(MSG1), "mojaveze aslaheye shoma baraye %d saat masdud shode ast", abs(LIC));
		format(MSG2, sizeof(MSG2), "Your weapon license has been suspended for %d hours", abs(LIC));
		SendPM(playerid, PMError, MSG1, MSG2, Token);
	}
    return 1;
}