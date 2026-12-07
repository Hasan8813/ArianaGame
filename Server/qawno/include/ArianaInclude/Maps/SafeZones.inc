#if defined _LOAD_ALL_MAPICON_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _LOAD_ALL_MAPICON_BY_MAMAD_PERSIAN_INC
#define MAX_SAFE_ZONE 2
new SafeZone[MAX_SAFE_ZONE], SafeZoneArea[MAX_SAFE_ZONE], Text:Sa;
stock LoadAllSafeZone(){
    Sa = TextDrawCreate(320.0, 3.0,"SafeZone"); TextDrawUseBox(Sa, false); TextDrawFont(Sa, TEXT_DRAW_FONT_3); TextDrawSetShadow(Sa,0); TextDrawSetOutline(Sa,2); TextDrawBackgroundColour(Sa,0x000000FF); TextDrawColour(Sa,0x00FF0DFF); TextDrawAlignment(Sa, TEXT_DRAW_ALIGN_CENTER); TextDrawLetterSize(Sa,0.3,1.4);
    SafeZone[0] = GangZoneCreate(1326.678344, -2474.135253, 1852.382568, -2185.529541);
    SafeZoneArea[0] = CreateDynamicRectangle(1326.678344, -2474.135253, 1852.382568, -2185.529541, 0, 0, -1);
    return 1;
}
stock ShowAllSafeZone(playerid){
    GangZoneShowForPlayer(playerid, SafeZone[0], 0x00CF0049);
    return 1;
}stock HideAllSafeZone(playerid){
    GangZoneHideForPlayer(playerid, SafeZone[0]);
    return 1;
}
stock bool:CheckSafeZoneID(areaid){
    if(areaid == SafeZoneArea[0]) return true;
    return false;
}
stock PlayerGoToSafeZone(playerid, Token){
    CheckPlayerTokenCmp(playerid, Token);
    TextDrawShowForPlayer(playerid, Sa);
    return 1;
}stock PlayerLeaveTheSafeZone(playerid, Token){
    CheckPlayerTokenCmp(playerid, Token);
    TextDrawHideForPlayer(playerid, Sa);
    return 1;
}