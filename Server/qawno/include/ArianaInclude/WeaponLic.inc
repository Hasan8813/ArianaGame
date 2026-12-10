#if defined _WEAPON_LIC_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _WEAPON_LIC_BY_MAMAD_PERSIAN_INC

//Checke bazikon har 3 saniye tu SystemeExam.inc e

#define WEAPON_LIC_FEE 400
new IndexPlaceWeaponLic;
#define MAX_WEPTEST_ROOM 8
new WorldPlaceWeaponLic, Iterator:ExamLic<MAX_PLAYERS>, Iterator:WepTestRoom<MAX_WEPTEST_ROOM>;
new WPO[3];
stock LoadWeaponLicSystem(){
    new indexid = AddPlace(-2093.601318, -2464.809814, 30.625000, 143.0, 301.704101, -75.168151, 1001.515625, 180.0, 4, INT_TYPE_GUN_TRAINING);
    if(indexid == -1) return print("[Error] dar load kardane systeme weapon lic");
    IndexPlaceWeaponLic = indexid;
    WorldPlaceWeaponLic = GetWorldPlace(indexid);
    CreateDynamicPickup(1581, 1, 295.702056, -58.774757, 1001.275625, WorldPlaceWeaponLic, 4, -1, 100.0);
    CreateDynamicPickup(1239, 1, -2093.601318, -2464.809814, 30.625000, 0, 0, -1, 200.0);
    Create3DTextLabel("Weapons School\nType /Enter to enter", 0xF3F3F3FF, -2093.601318, -2464.809814, 30.625000, 5.0, 0, true);
    CreateDynamicMapIcon(-2093.601318, -2464.809814, 30.625000, 36, 0, 0, 0, -1, 2000.0);
    Create3DTextLabel("To obtain a weapon license\nuse /exam\nExam fee: {1A7936}$%d", 0x70D8F8FF, 295.702056, -58.774757, 1001.275625, 5.0, WorldPlaceWeaponLic, true, WEAPON_LIC_FEE);
    CreateDynamicObject(8656, 329.709, -64.354, 1001.015, 0.000, 0.000, 0.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(8656, 327.809, -64.554, 1000.115, 0.000, 0.000, 0.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(2165, 294.950, -57.506, 1000.485, 0.000, 0.000, -109.999, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(1714, 293.722, -57.578, 1000.515, 0.000, 0.000, 49.999, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    CreateDynamicObject(19452,301.240,-57.173,1000.515,0.000,0.000,0.000, WorldPlaceWeaponLic,4,-1,100.000,100.000);
    CreateDynamicObject(19452,301.240,-66.873,1000.515,0.000,0.000,0.000,WorldPlaceWeaponLic,4,-1,100.000,100.000);
    CreateDynamicObject(19360,302.768,-71.782,1000.515,0.000,0.000,90.000,WorldPlaceWeaponLic,4,-1,100.000,100.000);
    WPO[0] = CreateDynamicObject(19315, 329.841, -56.893, 1002.615, 0.000,0.000, -90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    WPO[1] = CreateDynamicObject(19315, 328.041, -71.793, 1001.715, 0.000,0.000, 90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    WPO[2] = CreateDynamicObject(19315, 326.341, -56.893, 1001.015, 0.000,0.000, -90.000, WorldPlaceWeaponLic, 4, -1, 100.000, 100.000);
    for(new i; i < MAX_WEPTEST_ROOM; i++) Iter_Add(WepTestRoom, i);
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
stock EndWeaponTest(playerid, TOK){
    StopTestWeaponLicens(playerid);
    ResetPlayerWeapons(playerid);
    SetPlayerVirtualWorld(playerid, WorldPlaceWeaponLic);
	SetPlayerInterior(playerid, 4);
	SetPlayerPos(playerid, 296.482086, -61.929176, 1001.515625);
    SetPlayerFacingAngle(playerid, 270.0);
    SetFixCamera(playerid, TOK);
    PlayerPlace[playerid] = IndexPlaceWeaponLic;
    return 1;
}
stock ObjectWepLicShootet(playerid){
    if(GetPState(playerid) == STATE_WEAPON_TEST){
        new Score = GetInt(playerid, ScoreWepTest)+1;
        new TOK = GetPlayerToken(playerid);
        SetInt(playerid, ScoreWepTest, Score);
        if(GetPlayerWeapon(playerid) != WEAPON_M4){
            SendPM(playerid, PMBlueA, "Shoma be dalile taghalob dar azmun mardud shodid, dobare mitavanid dar azmun sherkat konid.", "You failed the exam due to cheating; you may take the exam again.", TOK);
            Iter_Remove(ExamLic, playerid);
            EndWeaponTest(playerid, TOK);
        }else if(Score >= 100){
            SendPM(playerid, PMBlueA, "Tabrik! Shoma azmun ra ba movafaghiyat poshte sar gozashtid, ba dasture \"/Account\" mitavanid mojavez haye khod ra moshahede konid.", "Congratulations! You have successfully passed the test, You can view your licenses using the \"/Account\" command.", TOK);
            SetPlayerPweaponlic(playerid, 60);
            FlagUpdate(playerid);
            Iter_Remove(ExamLic, playerid);
            EndWeaponTest(playerid, TOK);
        }else{
            new PlayerText:WepLicTDD = PlayerText:GetInt(playerid, WepLicTD);
	        PlayerTextDrawSetString(playerid, WepLicTDD, "Score: ~y~%d~w~/100", Score);
	        PlayerTextDrawShow(playerid, WepLicTDD);
        }
    }
    return 1;
}
new const Float:RoomPosWepLic[MAX_WEPTEST_ROOM][4] = {
    {302.891082, -59.60, 1001.515625, 270.0},
    {302.891082, -61.05, 1001.515625, 270.0},
    {302.891082, -62.65, 1001.515625, 270.0},
    {302.891082, -64.15, 1001.515625, 270.0},
    {302.891082, -65.65, 1001.515625, 270.0},
    {302.891082, -67.15, 1001.515625, 270.0},
    {302.891082, -68.75, 1001.515625, 270.0},
    {302.891082, -70.25, 1001.515625, 270.0}
};
stock StartTestWeaponLicens(playerid, Token){
    new Level = GetPlayerPlevel(playerid);
	if(Level < 3) return SendPM(playerid, PMError, "Baraye in mojavez, levele shoma bayad hadeaghal 3 bashad", "For this license, your level must be at least 3", Token);
    if(CheckPlayerMoneyForBuyAndSendError(playerid, WEAPON_LIC_FEE, Token)) return 1;
    new LIC = GetPlayerPweaponlic(playerid);
    if(LIC >= 0 && LIC <= 10){
        if(Iter_Count(WepTestRoom) == 0) return SendPM(playerid, PMError, "Hameye otagh haye azmun eshghal shode, lotfan daghayeghi digar talash konid", "All test rooms are occupied, please try again in a few minutes", Token);
        new numroom = Iter_First(WepTestRoom);
        Iter_Remove(WepTestRoom, numroom);
        SetInt(playerid, WepLicRoom, numroom+1);
        SetPlayerVirtualWorld(playerid, WorldPlaceWeaponLic);
        SetPlayerInterior(playerid, 4);
        SetPlayerPos(playerid, RoomPosWepLic[numroom][0], RoomPosWepLic[numroom][1], RoomPosWepLic[numroom][2]);
        SetPlayerFacingAngle(playerid, RoomPosWepLic[numroom][3]);
        SetCameraBehindPlayer(playerid);
        new PlayerText:WepLicTDD = CreatePlayerTextDraw(playerid, 257.0, 370.0, "~y~Be ~r~ahdaf ~y~shelik kon"); PlayerTextDrawFont(playerid, WepLicTDD, TEXT_DRAW_FONT_1); PlayerTextDrawLetterSize(playerid, WepLicTDD, 0.6, 3.5); PlayerTextDrawColour(playerid, WepLicTDD, 0xFFFFFFFF); PlayerTextDrawSetOutline(playerid, WepLicTDD, 1); PlayerTextDrawSetProportional(playerid, WepLicTDD, true); PlayerTextDrawSetShadow(playerid, WepLicTDD, true);
		PlayerTextDrawShow(playerid, WepLicTDD);
        SetInt(playerid, WepLicTD, _:WepLicTDD);
        SetPState(playerid, STATE_WEAPON_TEST);
        Iter_Add(ExamLic, playerid);
        StartObjectWepLicMoved();
        ResetPlayerWeapons(playerid);
        GivePlayerWeapon(playerid, WEAPON_M4, 300);
        GiveMoney(playerid, 1, -WEAPON_LIC_FEE, Token), MoneyLog(-WEAPON_LIC_FEE, playerid, -1, -1, "Weapon Lic", "/Exam");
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
stock StopTestWeaponLicens(playerid){
    new Room = GetInt(playerid, WepLicRoom);
    SetPState(playerid, 0);
    if(Room <= 0) return 1;
    Iter_Add(WepTestRoom, Room-1);
    DeleteV(playerid, WepLicRoom);
    DeleteV(playerid, ScoreWepTest);
    DeleteV(playerid, TimerWepLicTest);
    new IdT = GetInt(playerid, WepLicTD);
    if(IdT != _:INVALID_TEXT_DRAW){
        PlayerTextDrawDestroy(playerid, PlayerText:IdT);
        SetInt(playerid, WepLicTD, _:INVALID_TEXT_DRAW);
    }
    if(Iter_Count(WepTestRoom) == MAX_WEPTEST_ROOM) StopObjectWepLicMove();
    return 1;
}