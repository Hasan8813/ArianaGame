#if defined _ARIANA_ANTICHEAT_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _ARIANA_ANTICHEAT_BY_MAMAD_PERSIAN_INC

new AntiEnterAllCar[MAX_PLAYERS];
new RemovePlayerVehVariable[MAX_PLAYERS];
new ChangedGunAntiCheat[MAX_PLAYERS];
new AntiChangedGunLic[MAX_PLAYERS];
stock ResetAntiCheatVariable(playerid){
    AntiEnterAllCar[playerid] = 0;
	RemovePlayerVehVariable[playerid] = 0;
	ChangedGunAntiCheat[playerid] = 0;
	AntiChangedGunLic[playerid] = 0;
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
IPacket:207(playerid, BitStream:bs){
	BS_IgnoreBits(bs, 8);
	new onFootData[PR_OnFootSync];
	BS_ReadOnFootSync(bs, onFootData);
	new weaponid = onFootData[PR_weaponId];
	if(ChangedGunAntiCheat[playerid] != weaponid){
		ChangedGunAntiCheat[playerid] = weaponid;
		if(weaponid > 15 && GetPlayerPweaponlic(playerid) <= 0){
			if(GetPState(playerid) != STATE_WEAPON_TEST){
				ResetPlayerWeapons(playerid);
				SendPM(playerid, PMBlueA, "Shoma mojaveze aslahe nadarid.", "You do not have a weapon license.", GetPlayerToken(playerid));
			}
		}
	}
	return 1;
}
IPacket:206(playerid, BitStream:bs){
	if(GetPlayerPweaponlic(playerid) <= 0){
		if(GetPState(playerid) != STATE_WEAPON_TEST){
			Kick(playerid);
			return 0;
		}
	}
	return 1;
}