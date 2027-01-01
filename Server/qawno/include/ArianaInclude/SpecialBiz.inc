#if defined _SPECIAL_BIZ_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _SPECIAL_BIZ_BY_MAMAD_PERSIAN_INC
new BizID[MAX_BIZ], BizType[MAX_BIZ], BizName[MAX_BIZ][41], Text3D:BizLabel[MAX_BIZ], PlaceForThisBiz[MAX_BIZ], BizStandardPrice[MAX_BIZ], BizForSellPrice[MAX_BIZ], BizOwnerPID[MAX_BIZ], BizOwnerName[MAX_BIZ][25], BizFund[MAX_BIZ], BizReqLevel[MAX_BIZ], BizProds[MAX_BIZ], BizProdsMax[MAX_BIZ];


new Iterator:Bizs<MAX_BIZ>;

stock BizFlagUpdate(Biz){
    if(Iter_Contains(Bizs, Biz)) return 1;
    Iter_Add(Bizs, Biz);
    return 1;
}
stock LoadAllBiz(){
    mysql_tquery(sql, "SELECT bid, x, y, z, a, tx, ty, tz, ta, intid, mapicon, type, bname, stanprice, reqlevel, owner_pid, owner_name, bizfsprice, bizfund, bizprods, bizprodsmax FROM biz ORDER by bid", "LoadedAllBiz");
    SetTimer("UpdateAllBizToDataBase", 10000, true);
    return 1;
}
forward UpdateAllBizToDataBase();
public UpdateAllBizToDataBase(){
    if(Iter_Count(Bizs) == 0) return 1;
    foreach(new bi : Bizs){
        new query[250];
        mysql_format(sql, query, sizeof(query), "UPDATE biz SET bname = '%e', owner_name = '%e', bizfsprice = %d, bizfund = %d, bizprods = %d WHERE bid = %d", BizName[bi], BizOwnerName[bi], BizForSellPrice[bi], BizFund[bi], BizProds[bi], BizID[bi]);
        mysql_pquery(sql, query, "BizUpdated", "d", bi);
        Querys++;
    }
    return 1;
}forward BizUpdated(Biz); public BizUpdated(Biz) return Querys--, Iter_Remove(Bizs, Biz);
stock UpdateBizLabel(BID, bool:create = false){
    new StrLabel[400], PriceB[40];
    if(BizOwnerPID[BID] == -1) FormatNumber(BizStandardPrice[BID], PriceB), format(StrLabel, sizeof(StrLabel), "Business ID %d\n{36F5A5}Business Price: {1A7936}$%s\n{36F5A5}Required Level: {F3F3F3}%d\n{36F5A5}Use the {F3F3F3}/buybiz {36F5A5}command to purchase this business\n{F3F3F3}Use /Enter to enter", BizID[BID], PriceB, BizReqLevel[BID]);
    else if(BizOwnerPID[BID] > 0 && BizForSellPrice[BID] > 0) FormatNumber(BizForSellPrice[BID], PriceB), format(StrLabel, sizeof(StrLabel), "Business ID %d\n{F3F3F3}%s\n{36F5A5}The owner of this business: {F3F3F3}%s\n{36F5A5}Business Price: {1A7936}$%s\n{36F5A5}Required Level: {F3F3F3}%d\n{36F5A5}Use the {F3F3F3}/buybiz {36F5A5}command to purchase this business\n{F3F3F3}Use /Enter to enter", BizID[BID], BizName[BID], BizOwnerName[BID], PriceB, BizReqLevel[BID]);
    else format(StrLabel, sizeof(StrLabel), "Business ID %d\n{F3F3F3}%s\n{36F5A5}The owner of this business: {F3F3F3}%s\n{F3F3F3}Use /Enter to enter", BizID[BID], BizName[BID], BizOwnerName[BID]);
    if(create) BizLabel[BID] =  CreateDynamic3DTextLabel(StrLabel, 0x36F5A5FF, PlaceX[PlaceForThisBiz[BID]], PlaceY[PlaceForThisBiz[BID]], PlaceZ[PlaceForThisBiz[BID]], 8.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, 0, 0, -1, 150.0);
    else UpdateDynamic3DTextLabelText(BizLabel[BID], 0x36F5A5FF, StrLabel);
    return 1;
}
forward LoadedAllBiz();
public LoadedAllBiz(){
    new rows = cache_num_rows();
    for(new i; i < rows; i++){
        if(i >= MAX_BIZ){
            print("[Warning]: Biz haye sakhte shode bishtar az saghfe tayin shodeye MAX_BIZ ast!");
            break;
        }
        new Float:x, Float:y, Float:z, Float:a, Float:tx, Float:ty, Float:tz, Float:ta, intid, mapicon;
        cache_get_value_name_int(i, "bid", BizID[i]);
        cache_get_value_name_float(i, "x", x);
        cache_get_value_name_float(i, "y", y);
        cache_get_value_name_float(i, "z", z);
        cache_get_value_name_float(i, "a", a);
        cache_get_value_name_float(i, "tx", tx);
        cache_get_value_name_float(i, "ty", ty);
        cache_get_value_name_float(i, "tz", tz);
        cache_get_value_name_float(i, "ta", ta);
        cache_get_value_name_int(i, "intid", intid);
        cache_get_value_name_int(i, "mapicon", mapicon);
        cache_get_value_name_int(i, "type", BizType[i]);
        cache_get_value_name(i, "bname", BizName[i]);
        cache_get_value_name_int(i, "stanprice", BizStandardPrice[i]);
        cache_get_value_name_int(i, "reqlevel", BizReqLevel[i]);
        cache_get_value_name_int(i, "owner_pid", BizOwnerPID[i]);
        cache_get_value_name(i, "owner_name", BizOwnerName[i]);
        cache_get_value_name_int(i, "bizfsprice", BizForSellPrice[i]);
        cache_get_value_name_int(i, "bizfund", BizFund[i]);
        cache_get_value_name_int(i, "bizprods", BizProds[i]);
        cache_get_value_name_int(i, "bizprodsmax", BizProdsMax[i]);
        if(mapicon > 0) CreateDynamicMapIcon(x, y, z, mapicon, 0, 0, 0, -1, 2000.0);
        CreateDynamicPickup(1239, 1, x, y, z, 0, 0, -1, 150.0);
        PlaceForThisBiz[i] = AddPlace(x, y, z, a, tx, ty, tz, ta, intid, BizType[i], i);
        if(PlaceForThisBiz[i] == -1){
            print("[Warning]: Place ha be saghfe tayin shode resid!");
            continue;
        }CreateObjectToBiz(BizID[i], PlaceForThisBiz[i]);
        UpdateBizLabel(i, true);
    }return 1;
}
stock FindBizIndexID(Biz){
    for(new i; i < MAX_BIZ; i++){
        if(BizID[i] == Biz) return i;
    }return -1;
}
stock CheckPlayerNumberOfBiz(playerid){
    new pid = GetPlayerPID(playerid);
    new numbers;
    for(new i; i < MAX_BIZ; i++){
        if(BizOwnerPID[i] == pid) numbers++;
    }return numbers;
}
stock GetPlayerBizIndexID(playerid, Number){
    new Num, BiD = -1;
    new pid = GetPlayerPID(playerid);
    for(new i; i < MAX_BIZ; i++){
        if(BizOwnerPID[i] == pid){
            Num++;
            BiD = i;
        }
        if(Num == Number) break;
    }return BiD;
}
stock SetBizName(Biz, const NameB[]){
    format(BizName[Biz], sizeof(BizName[]), "%s", NameB);
    UpdateBizLabel(Biz);
    BizFlagUpdate(Biz);
    return 1;
}
stock SetBizStandardPrice(Biz, Price){
    BizStandardPrice[Biz] = Price;
    UpdateBizLabel(Biz);
    BizFlagUpdate(Biz);
    return 1;
}
stock SetBizForSellPrice(Biz, Price){
    BizForSellPrice[Biz] = Price;
    UpdateBizLabel(Biz);
    BizFlagUpdate(Biz);
    return 1;
}
stock RecProds(Bizid, amount = 1){
    if(BizProds[Bizid] < amount){
        BizProds[Bizid] = 0;
    }else{
        BizProds[Bizid] -= amount;
    }
}
stock SendPmBizNotExist(playerid, Tok) return SendPM(playerid, PMError, "Shoma nazdike hich Businessi nistid", "You are not near any business", Tok);
CMD:bizstatus(playerid){
    new Tok = GetPlayerToken(playerid);
    new bid = FindPlaceForEnter(playerid);
    if(bid == -1 || BizForThisPlace[bid] == -1 ) return SendPmBizNotExist(playerid, Tok);
    new BI = BizForThisPlace[bid];
    if(BI == -1) return SendPmBizNotExist(playerid, Tok);
    if(BizOwnerPID[BI] > 0 && BizForSellPrice[BI] == 0 && BizOwnerPID[BI] != GetPlayerPID(playerid)) return SendPM(playerid, PMError, "In business forooshi nist", "This business is not for sale", Tok);
    new MSG1[100], FundsStr[16], ValueStr[16];
    FormatNumber(BizFund[BI], FundsStr);
    format(MSG1, sizeof(MSG1), "Business Name: %s", BizName[BI]);
    SendLongMessage(playerid, -1, MSG1, Tok);
    FormatNumber(BizStandardPrice[BI], ValueStr);
    format(MSG1, sizeof(MSG1), "Fund: {1A7936}$%s {FFFFFF}| Value: {1A7936}$%s {FFFFFF}| Prods: %d/%d", FundsStr, ValueStr, BizProds[BI], BizProdsMax[BI]);
    SendLongMessage(playerid, -1, MSG1, Tok);
    return 1;
}
CMD:buybiz(playerid){
    new Tok = GetPlayerToken(playerid);
    new bid = FindPlaceForEnter(playerid);
    if(bid == -1 || BizForThisPlace[bid] == -1) return SendPmBizNotExist(playerid, Tok);
    new BI = BizForThisPlace[bid];
    if(BI == -1) return SendPmBizNotExist(playerid, Tok);
    new Level = GetPlayerPlevel(playerid);
    new PID = GetPlayerPID(playerid);
    if(PID == BizOwnerPID[BI]) return SendPM(playerid, PMError, "Shoma maleke in business hastid", "You are the owner of this business", Tok);
    if(GetPlayerPmonthtimeplay(playerid) < 15) return SendPM(playerid, PMError, "Baraye kharide business, bayad hadeaghal 15 saat dar mah bazi karde bashid", "To purchase a business, you must have played for at least 15 hours per month", Tok);
    if(BizBuyClosed[BI]) return SendPM(playerid, PMError, "In business ghabele kharid nist, lotfan chand daghighe digar talash konid", "This business cannot be purchased, please try again in a few minutes", Tok);
    if(BizOwnerPID[BI] > 0 && BizForSellPrice[BI] > 0){
        if(Level < BizReqLevel[BI]){
            new MSG1[80], MSG2[80];
            format(MSG1, sizeof(MSG1), "Kharide in business niyazmande levele %d ast", BizReqLevel[BI]);
            format(MSG2, sizeof(MSG2), "Purchasing this business requires level %d", BizReqLevel[BI]);
            SendPM(playerid, PMError, MSG1, MSG2, Tok);
            return 1;
        }
        CheckPlayerMoneyForBuyAndSendError(playerid, BizForSellPrice[BI], Tok);
        GiveMoney(playerid, 1, -BizForSellPrice[BI], Tok);
        new Res[50];
        format(Res, sizeof(Res), "Buybiz ID %d", BizID[BI]);
        MoneyLog(-BizForSellPrice[BI], playerid, -1, -1, Res, "/Buybiz");
        new query[200];
        GetNameP(playerid);
        mysql_format(sql, query, sizeof(query), "UPDATE biz SET owner_pid = %d, owner_name = '%e', bizfsprice = 0 WHERE bid = %d -- PID:%d:%d", GetPlayerPID(playerid), Name, BizID[BI], playerid, Tok);
        mysql_pquery(sql, query, "BizBuyed", "idsdddd", playerid, PID, Name, BI, bid, Tok, BizForSellPrice[BI]);
        SetInt(playerid, BizBuyIndexid, BI);
        SetInt(playerid, BizBuyPrice, BizForSellPrice[BI]);

        BizBuyClosed[BI] = true;
        Querys++;
    }else if(BizOwnerPID[BI] == -1){
        if(Level < BizReqLevel[BI]){
            new MSG1[80], MSG2[80];
            format(MSG1, sizeof(MSG1), "Kharide in business niyazmande levele %d ast", BizReqLevel[BI]);
            format(MSG2, sizeof(MSG2), "Purchasing this business requires level %d", BizReqLevel[BI]);
            SendPM(playerid, PMError, MSG1, MSG2, Tok);
            return 1;
        }
        CheckPlayerMoneyForBuyAndSendError(playerid, BizStandardPrice[BI], Tok);
        GiveMoney(playerid, 1, -BizStandardPrice[BI], Tok);
        new Res[50];
        format(Res, sizeof(Res), "Buybiz ID %d", BizID[BI]);
        MoneyLog(-BizStandardPrice[BI], playerid, -1, -1, Res, "/Buybiz");
        new query[200];
        GetNameP(playerid);
        mysql_format(sql, query, sizeof(query), "UPDATE biz SET owner_pid = %d, owner_name = '%e', bizfsprice = 0 WHERE bid = %d -- PID:%d:%d", GetPlayerPID(playerid), Name, BizID[BI], playerid, Tok);
        mysql_pquery(sql, query, "BizBuyed", "idsdddd", playerid, PID, Name, BI, bid, Tok, 0);
        SetInt(playerid, BizBuyIndexid, BI);
        SetInt(playerid, BizBuyPrice, BizStandardPrice[BI]);
        BizBuyClosed[BI] = true;
        Querys++;
    }else SendPM(playerid, PMError, "In business forooshi nist", "This business is not for sale", Tok);
    return 1;
}
CMD:sellbiz(playerid, params[]){
    new Tok = GetPlayerToken(playerid);
    if(CheckPlayerNumberOfBiz(playerid) == 0) return SendPM(playerid, PMError, "Shoma hich businessi nadarid", "You have no business", Tok);
    new bid = FindPlaceForEnter(playerid);
    if(bid == -1 || BizForThisPlace[bid] == -1) return SendPmBizNotExist(playerid, Tok);
    new BI = BizForThisPlace[bid];
    if(BI == -1) return SendPmBizNotExist(playerid, Tok);
    new PID = GetPlayerPID(playerid);
    if(PID != BizOwnerPID[BI]) return SendPM(playerid, PMError, "Shoma maleke in business nistid", "You are not the owner of this business", Tok);
    new NewPrice;
    if(sscanf(params, "d", NewPrice)) return SendSyntaxCommand(playerid, "sellbiz <Price>", Tok), SendPM(playerid, PMWhite, "Baraye bastane foroosh gheymat ra 0 tanzim konid.", "Set the price to 0 to close the sale.", Tok);
    if(NewPrice > 1000000000 || NewPrice < 0) return SendPM(playerid, PMError, "Gheymate business bayad beyne $1 ta $1,000,000,000 bashad", "The business price must be between $1 and $1,000,000,000.", Tok);
    SetBizForSellPrice(BI, NewPrice);
    return 1;
}
CMD:sellbiztostate(playerid){
    new Tok = GetPlayerToken(playerid);
    if(CheckPlayerNumberOfBiz(playerid) == 0) return SendPM(playerid, PMError, "Shoma hich businessi nadarid", "You have no business", Tok);
    new bid = FindPlaceForEnter(playerid);
    if(bid == -1 || BizForThisPlace[bid] == -1) return SendPmBizNotExist(playerid, Tok);
    new BI = BizForThisPlace[bid];
    if(BI == -1) return SendPmBizNotExist(playerid, Tok);
    new PID = GetPlayerPID(playerid);
    if(PID != BizOwnerPID[BI]) return SendPM(playerid, PMError, "Shoma maleke in business nistid", "You are not the owner of this business", Tok);
    return 1;
}
CMD:namebiz(playerid, params[]){
    new Tok = GetPlayerToken(playerid);
    if(CheckPlayerNumberOfBiz(playerid) == 0) return SendPM(playerid, PMError, "Shoma hich businessi nadarid", "You have no business", Tok);
    new bid = FindPlaceForEnter(playerid);
    if(bid == -1 || BizForThisPlace[bid] == -1) return SendPmBizNotExist(playerid, Tok);
    new BI = BizForThisPlace[bid];
    if(BI == -1) return SendPmBizNotExist(playerid, Tok);
    new PID = GetPlayerPID(playerid);
    if(PID != BizOwnerPID[BI]) return SendPM(playerid, PMError, "Shoma maleke in business nistid", "You are not the owner of this business", Tok);
    if(strlen(params) > 40) return SendPM(playerid, PMError, "Esme business mitavanad hadeaksar 40 harf bashad", "The business name can be a maximum of 40 characters long", Tok);
    new NewName[41];
    if(sscanf(params, "s[41]", NewName)) return SendSyntaxCommand(playerid, "namebiz <Name>", Tok);
    SetBizName(BI, NewName);
    return 1;
}
CMD:mybiz(playerid){
    new BizNum = CheckPlayerNumberOfBiz(playerid);
    new Tok = GetPlayerToken(playerid);
    if(BizNum == 0) return SendPM(playerid, PMError, "Shoma hich businessi nadarid", "You have no business", Tok);
    new DLGB[500];
    for(new i; i < BizNum; i++){
        new BI = GetPlayerBizIndexID(playerid, i+1);
        if(BI == -1) return ResetShowingDialog(playerid);
        if(i == 0) format(DLGB, sizeof(DLGB), "Business ID %d\n", BizID[BI]);
        else format(DLGB, sizeof(DLGB), "%sBusiness ID %d\n", DLGB, BizID[BI]);
    }
    ShowPlayerDialog(playerid, DIALOGID_MYBIZ, DIALOG_STYLE_LIST, "My biz", DLGB, "Select", "Cancel");
    SetShowingDialog(playerid, DIALOGID_MYBIZ);
    return 1;
}
SetDialogList(DIALOGID_MYBIZ){
    CheckPlayerOnlineAndLogin(playerid);
    CheckShowingDialog(playerid, DIALOGID_MYBIZ);
    if(!response) return ResetShowingDialog(playerid);
    new BIZNUM = CheckPlayerNumberOfBiz(playerid);
    if(BIZNUM == 0) return ResetShowingDialog(playerid);
    if(listitem >= BIZNUM || listitem < 0) return ResetShowingDialog(playerid);
    new BI = GetPlayerBizIndexID(playerid, listitem+1);
    if(BI == -1) return ResetShowingDialog(playerid);
    new BIZi[400], FSP[30], Value[40], Fund[40];
    FormatNumber(BizFund[BI], Fund);
    FormatNumber(BizStandardPrice[BI], Value);
    if(BizForSellPrice[BI] == 0) FSP = "{FF0000}No";
    else FormatNumber(BizForSellPrice[BI], FSP), format(FSP, sizeof(FSP), "{1A7936}$%s", FSP);
    format(BIZi, sizeof(BIZi), "{FFFFFF}ID: %d\nName: %s\nValue: {1A7936}%s\n{FFFFFF}For Sale: %s\n{FFFFFF}Level: %d\nFund: {1A7936}%s\n{FFFFFF}Prods: %d/%d", BizID[BI], BizName[BI], Value, FSP, BizReqLevel[BI], Fund, BizProds[BI], BizProdsMax[BI]);
    ShowPlayerDialog(playerid, DIALOGID_BIZINFO, DIALOG_STYLE_MSGBOX, "Biz information", BIZi, "Ok", "Back");
    return SetShowingDialog(playerid, DIALOGID_BIZINFO);
}SetDialogMSG(DIALOGID_BIZINFO){
    CheckPlayerOnlineAndLogin(playerid);
    CheckShowingDialog(playerid, DIALOGID_BIZINFO);
    if(!response){
        new BizNum = CheckPlayerNumberOfBiz(playerid);
        new DLGB[500];
        for(new i; i < BizNum; i++){
            new BI = GetPlayerBizIndexID(playerid, i+1);
            if(BI == -1) return ResetShowingDialog(playerid);
            if(i == 0) format(DLGB, sizeof(DLGB), "Business ID %d\n", BizID[BI]);
            else format(DLGB, sizeof(DLGB), "%sBusiness ID %d\n", DLGB, BizID[BI]);
        }
        ShowPlayerDialog(playerid, DIALOGID_MYBIZ, DIALOG_STYLE_LIST, "My biz", DLGB, "Select", "Cancel");
        return SetShowingDialog(playerid, DIALOGID_MYBIZ);
    }return ResetShowingDialog(playerid);
}
forward BizBuyed(playerid, PLID, const Name[], Biz, pid, Token, MoneyForOldOwner);
public BizBuyed(playerid, PLID, const Name[], Biz, pid, Token, MoneyForOldOwner){
    Querys--;
    DeleteV(playerid, BizBuyIndexid);
    DeleteV(playerid, BizBuyPrice);
    BizBuyClosed[Biz] = false;
    if(MoneyForOldOwner > 0){
        new plid = GetPlayeridWithPID(BizOwnerPID[Biz]);
        if(plid != -1){
            SetPlayerPbank(plid, GetPlayerPbank(plid) + MoneyForOldOwner);
            FlagUpdate(plid);
        }else{
            new query[100];
            mysql_format(sql, query, sizeof(query), "UPDATE users SET pBank = pBank + %d WHERE pid = %d", MoneyForOldOwner, BizOwnerPID[Biz]);
            mysql_pquery(sql, query, "MoneyForOldOwnerBiz");
            Querys++;
        }
    }
    BizOwnerPID[Biz] = PLID;
    format(BizOwnerName[Biz], 25, "%s", Name);
    BizForSellPrice[Biz] = 0;
    UpdateBizLabel(Biz);
    CheckPlayerTokenCmp(playerid, Token);
    PlayerPlace[playerid] = pid;
    SetPlayerInterior(playerid, PlaceInt[pid]);
    SetPlayerVirtualWorld(playerid, 1000+pid);
    SetPlayerPos(playerid, PlaceToX[pid], PlaceToY[pid], PlaceToZ[pid]);
    SetPlayerFacingAngle(playerid, PlaceToA[pid]);
    SetCameraBehindPlayer(playerid);
    return 1;
}forward MoneyForOldOwnerBiz(); public MoneyForOldOwnerBiz() return Querys--;



stock CreateObjectToBiz(Bizid, PlaceIndex){
    if(Bizid == 1){
        new W1 = GetWorldPlace(PlaceIndex);
        CreateDynamicPickup(2061, 1, 314.008392, -133.932052, 999.601562, W1, 7, -1, 50.0);
        CreateDynamicPickup(1242, 1, 308.123748, -141.220733, 999.601562, W1, 7, -1, 50.0);
        CreateDynamic3DTextLabel("To purchase a weapon, type the command /Buygun", 0xF3F3F3FF, 314.008392, -133.932052, 999.601562, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 7, -1, 50.0);
        CreateDynamic3DTextLabel("To purchase a armour, type the command /Buyarmour", 0xF3F3F3FF, 308.123748, -141.220733, 999.601562, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 7, -1, 50.0);
    }else if(Bizid == 2){
        new W1 = GetWorldPlace(PlaceIndex);
        CreateDynamicPickup(2061, 1, 295.510162, -38.063697, 1001.515625, W1, 1, -1, 50.0);
        CreateDynamicPickup(1242, 1, 298.126556, -37.143890, 1001.515625, W1, 1, -1, 50.0);
        CreateDynamic3DTextLabel("To purchase a weapon, type the command /Buygun", 0xF3F3F3FF, 295.510162, -38.063697, 1001.515625, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 1, -1, 50.0);
        CreateDynamic3DTextLabel("To purchase a armour, type the command /Buyarmour", 0xF3F3F3FF, 298.126556, -37.143890, 1001.515625, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 1, -1, 50.0);
    }else if(Bizid == 3){
        new W1 = GetWorldPlace(PlaceIndex);
        CreateDynamicPickup(2061, 1, 294.740386, -80.368911, 1001.515625, W1, 4, -1, 50.0);
        CreateDynamicPickup(1242, 1, 298.174926, -80.292007, 1001.515625, W1, 4, -1, 50.0);
	    CreateDynamic3DTextLabel("To purchase a weapon, type the command /Buygun", 0xF3F3F3FF, 294.740386, -80.368911, 1001.515625, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 4, -1, 50.0);
        CreateDynamic3DTextLabel("To purchase a armour, type the command /Buyarmour", 0xF3F3F3FF, 298.174926, -80.292007, 1001.515625, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, true, W1, 4, -1, 50.0);
    }
    return 1;
}
CMD:buygun(playerid){
    new Tok = GetPlayerToken(playerid);
    new plc = PlayerPlace[playerid];
    if(plc == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    new BI = BizForThisPlace[plc];
    if(BI == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    if(BizType[BI] != BIZ_TYPE_GUNSHOP) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    if(GetPlayerPweaponlic(playerid) <= 0) return SendPM(playerid, PMError, "Shoma mojaveze aslahe nadarid", "You do not have a weapon license", Tok);
    if(BizProds[BI] <= 0){
        SendPM(playerid, PMError, "Tamame mahsoolate in forooshgah forookhte shode", "All products in this store have been sold", Tok);
        return 1;
    }
    if(IsPlayerInRangeOfPoint(playerid, 5.0, 314.008392, -133.932052, 999.601562) || IsPlayerInRangeOfPoint(playerid, 5.0, 295.510162, -38.063697, 1001.515625) || IsPlayerInRangeOfPoint(playerid, 5.0, 294.740386, -80.368911, 1001.515625)){
        ShowPlayerDialog(playerid, DIALOGID_BUYGUNCMD, DIALOG_STYLE_LIST, "{FFFFFF}Gun Shop", "{FFFFFF}Silenced Pistol - {1A7936}$3\n{FFFFFF}Desert Eagle - {1A7936}$5\n{FFFFFF}Shotgun - {1A7936}$7\n{FFFFFF}MP5 - {1A7936}$7\n{FFFFFF}AK-47 - {1A7936}$9\n{FFFFFF}M4 - {1A7936}$11\n{FFFFFF}Rifle - {1A7936}$6\n{FFFFFF}Spray Can - {1A7936}$15\n{FFFFFF}Grenade - {1A7936}$190", "Select", "Cancel");
        SetShowingDialog(playerid, DIALOGID_BUYGUNCMD);
    }else SendPM(playerid, PMError, "Shoma nazdike forooshande nistid", "You are not near the seller", Tok);
    return 1;
}
SetDialogList(DIALOGID_BUYGUNCMD){
    CheckPlayerOnlineAndLogin(playerid);
	CheckShowingDialog(playerid, DIALOGID_BUYGUNCMD);
    new Tok = GetPlayerToken(playerid);
    new plc = PlayerPlace[playerid];
    if(plc == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    new BI = BizForThisPlace[plc];
    if(BI == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    if(BizType[BI] != BIZ_TYPE_GUNSHOP) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    if(GetPlayerPweaponlic(playerid) <= 0){
        SendPM(playerid, PMError, "Shoma mojaveze aslahe nadarid", "You do not have a weapon license", Tok);
        return ResetShowingDialog(playerid);
    }if(BizProds[BI] <= 0){
        SendPM(playerid, PMError, "Tamame mahsoolate in forooshgah forookhte shode", "All products in this store have been sold", Tok);
        return ResetShowingDialog(playerid);
    }
    if(!response) return ResetShowingDialog(playerid);
    if(listitem > 8 || listitem < 0) return ResetShowingDialog(playerid);
    SetInt(playerid, GunListForBuy, listitem);
    ShowPlayerDialog(playerid, DIALOGID_BUYGUNAMMO, DIALOG_STYLE_INPUT, "{FFFFFF}Ammunition", "{FFFFFF}Enter the amount of ammunition:\nYou can purchase a minimum of 1 and a maximum of 1,000 rounds of ammunition", "Buy", "Back");
    return SetShowingDialog(playerid, DIALOGID_BUYGUNAMMO);
}
SetDialogInput(DIALOGID_BUYGUNAMMO){
    CheckPlayerOnlineAndLogin(playerid);
	CheckShowingDialog(playerid, DIALOGID_BUYGUNAMMO);
    new Tok = GetPlayerToken(playerid);
    new plc = PlayerPlace[playerid];
    if(plc == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid), DeleteV(playerid, GunListForBuy);
    new BI = BizForThisPlace[plc];
    if(BI == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid), DeleteV(playerid, GunListForBuy);
    if(BizType[BI] != BIZ_TYPE_GUNSHOP) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid), DeleteV(playerid, GunListForBuy);
    if(GetPlayerPweaponlic(playerid) <= 0){
        SendPM(playerid, PMError, "Shoma mojaveze aslahe nadarid", "You do not have a weapon license", Tok);
        DeleteV(playerid, GunListForBuy);
        return ResetShowingDialog(playerid);
    }if(BizProds[BI] <= 0){
        SendPM(playerid, PMError, "Tamame mahsoolate in forooshgah forookhte shode", "All products in this store have been sold", Tok);
        DeleteV(playerid, GunListForBuy);
        return ResetShowingDialog(playerid);
    }if(!response){
        ShowPlayerDialog(playerid, DIALOGID_BUYGUNCMD, DIALOG_STYLE_LIST, "{FFFFFF}Gun Shop", "{FFFFFF}Silenced Pistol - {1A7936}$3\n{FFFFFF}Desert Eagle - {1A7936}$5\n{FFFFFF}Shotgun - {1A7936}$7\n{FFFFFF}MP5 - {1A7936}$7\n{FFFFFF}AK-47 - {1A7936}$9\n{FFFFFF}M4 - {1A7936}$11\n{FFFFFF}Rifle - {1A7936}$6\n{FFFFFF}Spray Can - {1A7936}$15\n{FFFFFF}Grenade - {1A7936}$190", "Select", "Cancel");
        DeleteV(playerid, GunListForBuy);
        return SetShowingDialog(playerid, DIALOGID_BUYGUNCMD);
    }
    new Ammo;
    if(sscanf(inputtext, "d", Ammo)) return ShowPlayerDialog(playerid, DIALOGID_BUYGUNAMMO, DIALOG_STYLE_INPUT, "{FFFFFF}Ammunition", "{FFFFFF}Enter the amount of ammunition:\nYou can purchase a minimum of 1 and a maximum of 1,000 rounds of ammunition", "Buy", "Back"), SetShowingDialog(playerid, DIALOGID_BUYGUNAMMO);
    if(Ammo < 1 || Ammo > 1000){
        ShowPlayerDialog(playerid, DIALOGID_BUYGUNAMMO, DIALOG_STYLE_INPUT, "{FFFFFF}Ammunition", "{FFFFFF}Enter the amount of ammunition:\n{FF0000}You can purchase a minimum of 1 and a maximum of 1,000 rounds of ammunition", "Buy", "Back");
        return SetShowingDialog(playerid, DIALOGID_BUYGUNAMMO);
    }
    new GunId, Fee;
    new AmmoFee = (Ammo / 100);
    if(AmmoFee < 1) AmmoFee = 1;
    switch(GetInt(playerid, GunListForBuy)){
        case 0: GunId = 23, Fee += 3, Fee += (AmmoFee * 2);
        case 1: GunId = 24, Fee += 5, Fee += (AmmoFee * 4);
        case 2: GunId = 25, Fee += 7, Fee += (AmmoFee * 6);
        case 3: GunId = 29 ,Fee += 7, Fee += (AmmoFee * 3);
        case 4: GunId = 30, Fee += 9, Fee += (AmmoFee * 4);
        case 5: GunId = 31, Fee += 11, Fee += (AmmoFee * 4);
        case 6: GunId = 33, Fee += 6, Fee += (AmmoFee * 5);
        case 7: GunId = 41, Fee += 15, Fee += (AmmoFee * 4);
        case 8: GunId = 16, Fee += (Ammo * 190);
    }if(CheckPlayerMoneyForBuyAndSendError(playerid, Fee, Tok)) return ResetShowingDialog(playerid), DeleteV(playerid, GunListForBuy);
    GiveMoney(playerid, 1, -Fee, Tok);
    GivePlayerWeapon(playerid, WEAPON:GunId, Ammo);
    RecProds(BI);
    if(Ammo > 500) RecProds(BI);
    BizFund[BI] += Fee;
    BizFlagUpdate(BI);
    DeleteV(playerid, GunListForBuy);
    return ResetShowingDialog(playerid);
}
CMD:buyarmour(playerid){
    new Tok = GetPlayerToken(playerid);
    new plc = PlayerPlace[playerid];
    if(plc == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    new BI = BizForThisPlace[plc];
    if(BI == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    if(BizType[BI] != BIZ_TYPE_GUNSHOP) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok);
    if(GetPlayerPweaponlic(playerid) <= 0) return SendPM(playerid, PMError, "Shoma mojaveze aslahe nadarid", "You do not have a weapon license", Tok);
    if(BizProds[BI] <= 0){
        SendPM(playerid, PMError, "Tamame mahsoolate in forooshgah forookhte shode", "All products in this store have been sold", Tok);
        return 1;
    }
    if(IsPlayerInRangeOfPoint(playerid, 5.0, 308.123748, -141.220733, 999.601562) || IsPlayerInRangeOfPoint(playerid, 5.0, 298.126556, -37.143890, 1001.515625) || IsPlayerInRangeOfPoint(playerid, 5.0, 298.174926, -80.292007, 1001.515625)){
        ShowPlayerDialog(playerid, DIALOGID_BUYARMOUR, DIALOG_STYLE_LIST, "{FFFFFF}Armour", "{FFFFFF}Armour 15% - {1A7936}$125\n{FFFFFF}Armour 25% - {1A7936}$220\n{FFFFFF}Armour 35% - {1A7936}$390", "Select", "Cancel");
        SetShowingDialog(playerid, DIALOGID_BUYARMOUR);
    }else SendPM(playerid, PMError, "Shoma nazdike forooshande nistid", "You are not near the seller", Tok);
    return 1;
}
SetDialogList(DIALOGID_BUYARMOUR){
    CheckPlayerOnlineAndLogin(playerid);
	CheckShowingDialog(playerid, DIALOGID_BUYARMOUR);
    new Tok = GetPlayerToken(playerid);
    new plc = PlayerPlace[playerid];
    if(plc == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    new BI = BizForThisPlace[plc];
    if(BI == -1) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    if(BizType[BI] != BIZ_TYPE_GUNSHOP) return SendPM(playerid, PMError, "Shoma dar gunshop nistid", "You are not in a gunshop", Tok), ResetShowingDialog(playerid);
    if(GetPlayerPweaponlic(playerid) <= 0){
        SendPM(playerid, PMError, "Shoma mojaveze aslahe nadarid", "You do not have a weapon license", Tok);
        return ResetShowingDialog(playerid);
    }if(BizProds[BI] <= 0){
        SendPM(playerid, PMError, "Tamame mahsoolate in forooshgah forookhte shode", "All products in this store have been sold", Tok);
        return ResetShowingDialog(playerid);
    }
    if(!response) return ResetShowingDialog(playerid);
    if(listitem > 2 || listitem < 0) return ResetShowingDialog(playerid);
    new Fee, Float:Armo;
    switch(listitem){
        case 0: Armo = 15.0, Fee = 125;
        case 1: Armo = 25.0, Fee = 220;
        case 2: Armo = 35.0, Fee = 390;
    }if(CheckPlayerMoneyForBuyAndSendError(playerid, Fee, Tok)) return ResetShowingDialog(playerid);
    GiveMoney(playerid, 1, -Fee, Tok);
    SetPlayerArmour(playerid, Armo);
    RecProds(BI);
    if(listitem == 1) RecProds(BI);
    if(listitem == 2) RecProds(BI, 2);
    BizFund[BI] += Fee;
    BizFlagUpdate(BI);
    return ResetShowingDialog(playerid);
}

stock UpdatePlayerAllBizName(playerid){//Harja ke esme bazikon taghir bokone bayad estefade beshe
    new BizNum = CheckPlayerNumberOfBiz(playerid);
    if(BizNum == 0) return 0;
    GetNameP(playerid)
    for(new i; i < BizNum; i++){
        new BI = GetPlayerBizIndexID(playerid, i+1);
        if(BI == -1) return 0;
        format(BizOwnerName[BI], 25, "%s", Name);
        UpdateBizLabel(BI);
        BizFlagUpdate(BI);
    }return 1;
}