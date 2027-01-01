#if defined _HOUSE_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _HOUSE_BY_MAMAD_PERSIAN_INC
new HouseID[MAX_HOUSE], Text3D:HouseLabel[MAX_HOUSE], PlaceForThisHouse[MAX_HOUSE], HouseStandardPrice[MAX_HOUSE], HouseForSellPrice[MAX_HOUSE], HouseOwnerPID[MAX_HOUSE], HouseOwnerName[MAX_HOUSE][25], HouseFund[MAX_HOUSE], HouseReqLevel[MAX_HOUSE];

new Iterator:Houses<MAX_HOUSE>;


stock LoadAllHouse(){
    mysql_tquery(sql, "SELECT hid, x, y, z, a, tx, ty, tz, ta, intid, stanprice, reqlevel, owner_pid, owner_name, housefsprice, housefund FROM house ORDER by hid", "LoadedAllHouse");
	SetTimer("UpdateAllHouseToDataBase", 10000, true);
	return 1;
}
stock UpdateHouseLabel(BID, bool:create = false){
    new StrLabel[400], PriceB[40];
    if(HouseOwnerPID[BID] == -1) FormatNumber(HouseStandardPrice[BID], PriceB), format(StrLabel, sizeof(StrLabel), "Business ID %d\n{608B7E}Business Price: {F3F3F3}$%s\n{608B7E}Required Level: {F3F3F3}%d\n{608B7E}Use the {F3F3F3}/buybiz {608B7E}command to purchase this business\n{F3F3F3}Use /Enter to enter", HouseID[BID], PriceB, HouseReqLevel[BID]);
    else if(HouseOwnerPID[BID] > 0 && HouseForSellPrice[BID] > 0) FormatNumber(HouseForSellPrice[BID], PriceB), format(StrLabel, sizeof(StrLabel), "Business ID %d\nThe owner of this business: {F3F3F3}%s\n{608B7E}Business Price: {1A7936}$%s\n{608B7E}Required Level: {F3F3F3}%d\n{608B7E}Use the {F3F3F3}/buybiz {608B7E}command to purchase this business\n{F3F3F3}Use /Enter to enter", HouseID[BID], HouseOwnerName[BID], PriceB, HouseReqLevel[BID]);
    else format(StrLabel, sizeof(StrLabel), "Business ID %d\nThe owner of this business: {F3F3F3}%s\n{F3F3F3}Use /Enter to enter", HouseID[BID], HouseOwnerName[BID]);
    if(create) HouseLabel[BID] =  CreateDynamic3DTextLabel(StrLabel, 0x608B7EFF, PlaceX[PlaceForThisHouse[BID]], PlaceY[PlaceForThisHouse[BID]], PlaceZ[PlaceForThisHouse[BID]], 8.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, 0, 0, -1, 150.0);
    else UpdateDynamic3DTextLabelText(HouseLabel[BID], 0x608B7EFF, StrLabel);
    return 1;
}
forward LoadedAllHouse();
public LoadedAllHouse(){
    new rows = cache_num_rows();
    for(new i; i < rows; i++){
        if(i >= MAX_HOUSE){
            print("[Warning]: Biz haye sakhte shode bishtar az saghfe tayin shodeye MAX_BIZ ast!");
            break;
        }
        new Float:x, Float:y, Float:z, Float:a, Float:tx, Float:ty, Float:tz, Float:ta, intid;
        cache_get_value_name_int(i, "hid", HouseID[i]);
        cache_get_value_name_float(i, "x", x);
        cache_get_value_name_float(i, "y", y);
        cache_get_value_name_float(i, "z", z);
        cache_get_value_name_float(i, "a", a);
        cache_get_value_name_float(i, "tx", tx);
        cache_get_value_name_float(i, "ty", ty);
        cache_get_value_name_float(i, "tz", tz);
        cache_get_value_name_float(i, "ta", ta);
        cache_get_value_name_int(i, "intid", intid);
        cache_get_value_name_int(i, "stanprice", HouseStandardPrice[i]);
        cache_get_value_name_int(i, "reqlevel", HouseReqLevel[i]);
        cache_get_value_name_int(i, "owner_pid", HouseOwnerPID[i]);
        cache_get_value_name(i, "owner_name", HouseOwnerName[i]);
        cache_get_value_name_int(i, "housefsprice", HouseForSellPrice[i]);
        cache_get_value_name_int(i, "housefund", HouseFund[i]);
        PlaceForThisHouse[i] = AddPlace(x, y, z, a, tx, ty, tz, ta, intid, TYPE_HOUSE, -1, i);
        if(PlaceForThisHouse[i] == -1){
            print("[Warning]: Place ha be saghfe tayin shode resid!");
            continue;
        }CreateObjectToBiz(HouseID[i], PlaceForThisHouse[i]);
        UpdateHouseLabel(i, true);
    }return 1;
}
CMD:house(playerid){
    mysql_tquery(sql, "INSERT INTO house (x, y, z, a, tx, ty, tz, ta, intid, stanprice, reqlevel, owner_pid, owner_name) VALUES (1667.481079, -2106.938476, 14.072273, 0.0, 2233.663818, -1114.835327, 1050.882812, 180.0, 5, 1000, 10, -1, 'None')");
    return 1;
}