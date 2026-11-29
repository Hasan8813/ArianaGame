#if defined _RESET_TIME_PLAY_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _RESET_TIME_PLAY_BY_MAMAD_PERSIAN_INC

new MonthOldUpdate, bool:MonthOldLoaded, bool:MonthOldBusy;
stock GetMonthKey(){
    new yY, mM, dD;
    getdate(yY, mM, dD);
    return yY * 100 + mM;
}
stock LoadMonthStats(){
    new query[100];
    mysql_format(sql, query, sizeof(query), "INSERT IGNORE INTO server_settings (name, value) VALUES ('MonthSettings', %d)", GetMonthKey());
    mysql_tquery(sql, query);
    mysql_tquery(sql, "SELECT value FROM server_settings WHERE name = 'MonthSettings'", "MonthStatsLoaded");
    return 1;
}forward MonthStatsLoaded();
public MonthStatsLoaded(){
    if(cache_num_rows() == 0) return print("[Error][MonthSystems]: Marker not found");
    cache_get_value_name_int(0, "value", MonthOldUpdate);
    MonthOldLoaded = true;
    return 1;
}
//Tu MySQLConnect.inc tu callbacke refresh database khunde mishe in har 1 daghighe
forward CheckMonthForResetTimePlay();
public CheckMonthForResetTimePlay(){
    if(!MonthOldLoaded || MonthOldBusy) return 0;
    new MK = GetMonthKey();
    if(MK <= MonthOldUpdate) return 0;
    MonthOldBusy = true;
    mysql_tquery(sql, "UPDATE users SET pMonthTimePlay = 0 WHERE pMonthTimePlay > 0", "UpdatedUsersMonth", "d", MK);
    Querys++;
    return 1;
}
forward UpdatedUsersMonth(newkey);
public UpdatedUsersMonth(newkey){
    new query[100];
    mysql_format(sql, query, sizeof(query), "UPDATE server_settings SET value = %d WHERE name = 'MonthSettings'", newkey);
    mysql_tquery(sql, query, "MonthSettingUpdated", "%d", newkey);
    return 1;
}
forward MonthSettingUpdated(newkey);
public MonthSettingUpdated(newkey){
    Querys--;
    MonthOldUpdate = newkey;
    MonthOldBusy = false;
    foreach(new pl : Player) if(GetPlayerLogin(pl) == 1) SetPlayerPmonthtimeplay(pl, 0);
    printf("[MonthSystems]: Reset all player month timeplay done for %d", newkey);
    return 1;
}