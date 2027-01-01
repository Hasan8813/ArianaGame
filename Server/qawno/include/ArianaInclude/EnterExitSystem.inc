#if defined _ENTER_EXIT_SYSTEME_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _ENTER_EXIT_SYSTEME_BY_MAMAD_PERSIAN_INC


#define MAX_PLACES   1000
//Type Enter Exit interiors
#define                 INT_TYPE_GUNSHOP                1
#define                 INT_TYPE_GUN_TRAINING               2


//***********Dast kari nashe*************//
#define CELL_SIZE    100.0
#define CELL_ORIGIN  10000.0
#define CELL_ALL       200
new CellHead[CELL_ALL * CELL_ALL] = {-1, ...}; 
new PlaceNextFind[MAX_PLACES], bool:PlaceActive[MAX_PLACES];
stock GridXID(Float:Val){
    new Cl = floatround((Val + CELL_ORIGIN) / CELL_SIZE, floatround_floor);
    if(Cl < 0) return 0;
    if(Cl >= CELL_ALL) return CELL_ALL - 1;
    return Cl;
}
//*******************************************************//

new Float:PlaceX[MAX_PLACES], Float:PlaceY[MAX_PLACES], Float:PlaceZ[MAX_PLACES], Float:PlaceA[MAX_PLACES];
new Float:PlaceToX[MAX_PLACES], Float:PlaceToY[MAX_PLACES], Float:PlaceToZ[MAX_PLACES], Float:PlaceToA[MAX_PLACES];
new PlaceInt[MAX_PLACES], PlaceType[MAX_PLACES], BizForThisPlace[MAX_PLACES], HouseForThisPlace[MAX_PLACES], PlaceCount;
new PlayerPlace[MAX_PLAYERS] = {-1, ...};
stock FindPlaceForEnter(playerid){
    new Float:px, Float:py, Float:pz;
    GetPlayerPos(playerid, px, py, pz);
    new cx = GridXID(px), cy = GridXID(py);
    for(new gy = cy - 1; gy <= cy + 1; gy++){
        if(gy < 0 || gy >= CELL_ALL) continue;
        for(new gx = cx - 1; gx <= cx + 1; gx++){
            if(gx < 0 || gx >= CELL_ALL) continue;
            for(new id = CellHead[gy * CELL_ALL + gx]; id != -1; id = PlaceNextFind[id]){
                if(!PlaceActive[id]) continue;
                if(IsPlayerInRangeOfPoint(playerid, 2.0, PlaceX[id], PlaceY[id], PlaceZ[id])) return id;
            }
        }
    }return -1;
}

stock AddPlace(Float:x, Float:y, Float:z, Float:a, Float:tox, Float:toy, Float:toz, Float:toa, int_id, type, PlaceForBiz = -1, PlaceForHouse = -1){
    if(PlaceCount >= MAX_PLACES) return -1;
    new pid = PlaceCount++;
    PlaceX[pid] = x; PlaceY[pid] = y; PlaceZ[pid] = z; PlaceA [pid] = a;
    PlaceToX[pid] = tox; PlaceToY[pid] = toy; PlaceToZ[pid] = toz, PlaceToA[pid] = toa;
    PlaceInt[pid] = int_id;
    PlaceType[pid] = type;
    BizForThisPlace[pid] = PlaceForBiz;
    HouseForThisPlace[pid] = PlaceForHouse;
    PlaceActive[pid] = true;
    new cell = GridXID(y) * CELL_ALL + GridXID(x);
    PlaceNextFind[pid] = CellHead[cell];
    CellHead[cell] = pid;
    return pid;
}
stock RemovePlace(pid){
    if(pid < 0 || pid >= PlaceCount || !PlaceActive[pid]) return 0;
    PlaceActive[pid] = false;
    foreach(new p : Player){
        if(PlayerPlace[p] != pid) continue;
        PlayerPlace[p] = -1;
        SetPlayerInterior(p, 0);
        SetPlayerVirtualWorld(p, 0);
        SetPlayerPos(p, PlaceX[pid], PlaceY[pid], PlaceZ[pid]);
        SetPlayerFacingAngle(p, PlaceA[pid]);
        SetCameraBehindPlayer(p);
    }return 1;
}
stock GetWorldPlace(indexid) return 1000+indexid;
CMD:enter(playerid){
    if(PlayerIsDeathing[playerid]) return 1;
    new Tok = GetPlayerToken(playerid);
    if(PlayerPlace[playerid] != -1) return SendPM(playerid, PMError, "Shoma nazdike hich dare vorudi nistid", "You are not near any entrance valley", Tok);
    new pid = FindPlaceForEnter(playerid);
    if(pid == -1) return SendPM(playerid, PMError, "Shoma nazdike hich dare vorudi nistid", "You are not near any entrance valley", Tok);
    PlayerPlace[playerid] = pid;
    SetPlayerInterior(playerid, PlaceInt[pid]);
    SetPlayerVirtualWorld(playerid, 1000+pid);
    SetPlayerPos(playerid, PlaceToX[pid], PlaceToY[pid], PlaceToZ[pid]);
    SetPlayerFacingAngle(playerid, PlaceToA[pid]);
    SetCameraBehindPlayer(playerid);
    return 1;
}

CMD:exit(playerid){
    if(PlayerIsDeathing[playerid]) return 1;
    new Int = PlayerPlace[playerid];
    new Tok = GetPlayerToken(playerid);
    if(Int == -1) return SendPM(playerid, PMError, "Shoma be hich noghteye khoruji nazdik nistid", "You are not close to any exit point", Tok);
    if(GetPlayerVirtualWorld(playerid) != 1000+Int) return 1;
    if(!IsPlayerInRangeOfPoint(playerid, 3.0, PlaceToX[Int], PlaceToY[Int], PlaceToZ[Int])) return SendPM(playerid, PMError, "Shoma be hich noghteye khoruji nazdik nistid", "You are not close to any exit point", Tok);
    PlayerPlace[playerid] = -1;
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetPlayerPos(playerid, PlaceX[Int], PlaceY[Int], PlaceZ[Int]);
    SetPlayerFacingAngle(playerid, PlaceA[Int]);
    SetCameraBehindPlayer(playerid);
    return 1;
}
CMD:create(playerid){
    mysql_tquery(sql, "INSERT INTO biz (x, y, z, a, tx, ty, tz, ta, intid, mapicon, type, bname, stanprice, reqlevel, owner_pid, owner_name, bizprodsmax) VALUES (1368.490722, -1279.759155, 13.546875, 270.0, 315.716735, -143.005462, 999.601562, 180.0, 7, 6, 1, 'Los Santos', 1000, 10, -1, 'None', 200)");
    mysql_tquery(sql, "INSERT INTO biz (x, y, z, a, tx, ty, tz, ta, intid, mapicon,  type, bname, stanprice, reqlevel, owner_pid, owner_name, bizprodsmax) VALUES (2176.974365, 925.194213, 11.099519, 0.0, 285.363342, -41.202697, 1001.515625, 180.0, 1, 6, 1, 'Los Ventos', 2000, 20, -1, 'None', 200)");
    mysql_tquery(sql, "INSERT INTO biz (x, y, z, a, tx, ty, tz, ta, intid, mapicon,  type, bname, stanprice, reqlevel, owner_pid, owner_name, bizprodsmax) VALUES (-2626.583984, 208.435226, 4.812500, 180.0, 285.791259, -86.175193, 1001.515625, 180.0, 4, 6, 1, 'San Fracisco', 3000, 30, -1, 'None', 200)");
    return 1;
}
