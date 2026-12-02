#if defined _WEAPON_LIC_BY_MAMAD_PERSIAN_INC
	#endinput
#endif
#define _WEAPON_LIC_BY_MAMAD_PERSIAN_INC

new IndexPlaceWeaponLic;
new WorldPlaceWeaponLic;
new WPO[3];
stock LoadWeaponLicSystem(){
    new indexid = AddPlace(-2093.601318, -2464.809814, 30.625000, 143.0, 301.704101, -75.168151, 1001.515625, 180.0, 4, INT_TYPE_GUN_TRAINING);
    if(indexid == -1) return print("[Error] dar load kardane systeme weapon lic");
    IndexPlaceWeaponLic = indexid;
    WorldPlaceWeaponLic = GetWorldPlace(indexid);
    WPO[0] = CreateDynamicObject(1583,330.341,-59.103,1000.515,0.000,0.000,-90.000, WorldPlaceWeaponLic, 4, -1, 100);
    WPO[1] = CreateDynamicObject(1583,330.302,-64.234,1000.515,0.000,0.000,-90.000, WorldPlaceWeaponLic, 4, -1, 100);
    WPO[2] = CreateDynamicObject(1583,330.302,-69.233,1000.515,0.000,0.000,-90.000, WorldPlaceWeaponLic, 4, -1, 100);
    return 1;
}