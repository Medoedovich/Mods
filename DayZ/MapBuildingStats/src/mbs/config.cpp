class CfgPatches
{
    class MBS_MapBuildingStats
    {
        units[] = {};
        weapons[] = {};
        requiredVersion = 0.1;
        requiredAddons[] = {"DZ_Data", "DZ_Scripts"};
    };
};
class CfgMods
{
    class MBS_MapBuildingStats
    {
        dir = "MapBuildingStats";
        name = "Map Building Stats";
        author = "Medoedovich";
        version = "0.2.0";
        type = "mod";
        dependencies[] = {"Mission"};
        class defs
        {
            class missionScriptModule
            {
                value = "";
                files[] = {"mbs/scripts/5_Mission"};
            };
        };
    };
};
