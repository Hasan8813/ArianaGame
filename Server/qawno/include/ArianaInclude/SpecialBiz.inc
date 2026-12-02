#if defined _SPECIAL_BIZ_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _SPECIAL_BIZ_BY_MAMAD_PERSIAN_INC
new BizID[MAX_BIZ], BizType[MAX_BIZ], BizName[MAX_BIZ][41], Text3D:BizLabel[MAX_BIZ], PlaceForThisBiz[MAX_BIZ], BizStandardPrice[MAX_BIZ], BizForSellPrice[MAX_BIZ], BizOwnerPID[MAX_BIZ], BizOwnerName[MAX_BIZ][25], BizFund[MAX_BIZ], BizReqLevel[MAX_BIZ], BizProds[MAX_BIZ], BizProdsMax[MAX_BIZ];
//Type Enter Exit interiors
#define                 INT_TYPE_GUNSHOP                1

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
        }UpdateBizLabel(i, true);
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
    new Num, BiD;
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
        if(BI == 0) return ResetShowingDialog(playerid);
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
    if(BI == 0) return ResetShowingDialog(playerid);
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
            if(BI == 0) return ResetShowingDialog(playerid);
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