// Standalone offline ChernarusPlus collector. No CE hive or object spawners.
void main()
{
    GetGame().GetWorld().SetDate(2026,6,15,12,0);
    vector position = "7500 0 7500";
    position[1] = GetGame().SurfaceY(position[0],position[2])+0.2;
    PlayerBase player = PlayerBase.Cast(GetGame().CreatePlayer(NULL,"SurvivorM_Mirek",position,0,"NONE"));
    if (player) GetGame().SelectPlayer(NULL,player);
    GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(MBSScan.Start,5000,false);
}
