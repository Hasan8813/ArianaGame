#if defined _SAFEZONE_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _SAFEZONE_BY_MAMAD_PERSIAN_INC
#define MAX_SAFE_ZONE 6
new SafeZone[MAX_SAFE_ZONE], SafeZoneArea[MAX_SAFE_ZONE], Text:Sa;
new const Float:SafeZonesPos[MAX_SAFE_ZONE][4] = {
    {1326.678344, -2474.135253, 1852.382568, -2185.529541},//Spawn
    {1350.282836, -1320.798583, 1385.100219, -1243.152465},//LS GunShop
    {2152.864990, 903.447692, 2209.618164, 940.075927},//LV GunShop
    {-2654.464843, 196.946502, -2594.573486, 227.076675},//SF GunShop
    {336.175292, 2475.714599, 443.462890, 2562.963623},//Fly School
    {-1779.031860, -258.854858, -1725.131225, -146.054748}//Harbor Sailing School
};
stock LoadAllSafeZone(){
    Sa = TextDrawCreate(320.0, 3.0,"SafeZone"); TextDrawUseBox(Sa, false); TextDrawFont(Sa, TEXT_DRAW_FONT_3); TextDrawSetShadow(Sa,0); TextDrawSetOutline(Sa,2); TextDrawBackgroundColour(Sa,0x000000FF); TextDrawColour(Sa,0x00FF0DFF); TextDrawAlignment(Sa, TEXT_DRAW_ALIGN_CENTER); TextDrawLetterSize(Sa,0.3,1.4);
    for(new i; i < MAX_SAFE_ZONE; i++){
        SafeZone[i] = GangZoneCreate(SafeZonesPos[i][0], SafeZonesPos[i][1], SafeZonesPos[i][2], SafeZonesPos[i][3]);
        SafeZoneArea[i] = CreateDynamicRectangle(SafeZonesPos[i][0], SafeZonesPos[i][1], SafeZonesPos[i][2], SafeZonesPos[i][3], 0, 0, -1);
    }
    return 1;
}
stock ShowAllSafeZone(playerid){
    for(new i; i < MAX_SAFE_ZONE; i++) GangZoneShowForPlayer(playerid, SafeZone[i], 0x00FF0049);
    return 1;
}stock HideAllSafeZone(playerid){
    for(new i; i < MAX_SAFE_ZONE; i++) GangZoneHideForPlayer(playerid, SafeZone[i]);
    return 1;
}
stock bool:CheckSafeZoneID(areaid){
    for(new i; i < MAX_SAFE_ZONE; i++){
        if(areaid == SafeZoneArea[i]) return true;
    }
    return false;
}
stock bool:CheckVehiclePosInSafeZone(Float:x, Float:y){
    for(new i; i < MAX_SAFE_ZONE; i++){
        if(x >= SafeZonesPos[i][0] && y >= SafeZonesPos[i][1] && x <= SafeZonesPos[i][2] && y <= SafeZonesPos[i][3]) return true;
    }return false;
}
stock PlayerGoToSafeZone(playerid, Token){
    CheckPlayerTokenCmp(playerid, Token);
    if(!Iter_Contains(PlayerInSafeZone, playerid)) Iter_Add(PlayerInSafeZone, playerid);
    IsPlayerInSafeZone[playerid] = true;
    TextDrawShowForPlayer(playerid, Sa);
    return 1;
}stock PlayerLeaveTheSafeZone(playerid, Token){
    CheckPlayerTokenCmp(playerid, Token);
    if(Iter_Contains(PlayerInSafeZone, playerid)) Iter_Remove(PlayerInSafeZone, playerid);
    IsPlayerInSafeZone[playerid] = false;
    TextDrawHideForPlayer(playerid, Sa);
    return 1;
}