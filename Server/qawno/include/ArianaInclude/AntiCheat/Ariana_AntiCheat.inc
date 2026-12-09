#if defined _ARIANA_ANTICHEAT_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _ARIANA_ANTICHEAT_BY_MAMAD_PERSIAN_INC

new AntiEnterAllCar[MAX_PLAYERS];
new RemovePlayerVehVariable[MAX_PLAYERS];
stock ResetAntiCheatVariable(playerid){
    AntiEnterAllCar[playerid] = 0;
	RemovePlayerVehVariable[playerid] = 0;
    return 1;
}
#define EjectPlayerVehicle(%0) RemovePlayerFromVehicle(%0), RemovePlayerVehVariable[%0] = 1
#define ResetPlayerAntiRemoveVehVariable(%0) AntiEnterAllCar[%0] = 0, RemovePlayerVehVariable[%0] = 0
IPacket:200(playerid, BitStream:bs){
	if(RemovePlayerVehVariable[playerid] == 1){
		AntiEnterAllCar[playerid]++;
		if(AntiEnterAllCar[playerid] >= 90){
            new IP[46];
            GetPlayerIp(playerid, IP);
			OnCheatDetected(playerid, IP, 0, 101);
			AntiEnterAllCar[playerid] = 0;
		}return 0;
	}
	return 1;
}
IPacket:206(playerid, BitStream:bs){
	if(IsPlayerInSafeZone[playerid]){
		SetPlayerArmedWeapon(playerid, WEAPON_FIST);
		SendPM(playerid, PMRed, "Dar manateghe amn nemitavanid az selah estefade konid.", "You cannot use weapons in the safezone.", GetPlayerToken(playerid));
		FreezePlayerFor5Sec(playerid, GetPlayerToken(playerid));
		return 0;
	}
	if(GetPlayerPweaponlic(playerid) <= 0){
		new St = GetPState(playerid);
		if(St != STATE_WEAPON_TEST){
			ResetPlayerWeapons(playerid);
			SendPM(playerid, PMBlueA, "Shoma mojaveze aslahe nadarid.", "You do not have a weapon license.", GetPlayerToken(playerid));
			return 0;
		}
	}
	return 1;
}
forward ChecksAntiCheat();
public ChecksAntiCheat(){
	foreach(new s : PlayerInSafeZone){
		if(GetPlayerLogin(s) == 0) continue;
		new KEY:key, upd, left;
		GetPlayerKeys(s, key, upd, left);
		if(key & KEY_FIRE){
			new Tok = GetPlayerToken(s);
			SendPM(s, PMRed, "Shoma ejaze nadarid be bazikonani ke dar manateghe amn hastand asib beresanid.","You are not allowed to harm players who are in safezones.", Tok);
			FreezePlayerFor5Sec(s, Tok);
		}
		if(!IsGunWeapon(GetPlayerWeapon(s))) continue;
		SetPlayerArmedWeapon(s, WEAPON_FIST);
	}
	foreach(new i : UnWepLicPlayer){
		if(GetPlayerPweaponlic(i) > 0) continue;
		if(GetPlayerLogin(i) == 0) continue;
		if(GetPState(i) == STATE_WEAPON_TEST) continue;
		if(!IsGunWeapon(GetPlayerWeapon(i))) continue;
		ResetPlayerWeapons(i);
		SendPM(i, PMBlueA, "Shoma mojaveze aslahe nadarid.", "You do not have a weapon license.", GetPlayerToken(i));
	}
	return 1;
}