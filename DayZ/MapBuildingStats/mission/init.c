// Standalone offline terrain collector. No CE hive or object spawners.
void main()
{
    GetGame().GetWorld().SetDate(2026,6,15,12,0);
    float center = GetGame().GetWorld().GetWorldSize() * 0.5;
    vector position = Vector(center,0,center);
    position[1] = GetGame().SurfaceY(position[0],position[2])+0.2;
    PlayerBase player = PlayerBase.Cast(GetGame().CreatePlayer(NULL,"SurvivorM_Mirek",position,0,"NONE"));
    if (player) GetGame().SelectPlayer(NULL,player);
    GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(MBSScan.Start,5000,false);
}
