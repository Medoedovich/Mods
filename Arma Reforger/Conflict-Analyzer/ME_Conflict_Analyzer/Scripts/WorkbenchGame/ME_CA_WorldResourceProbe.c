// Read-only feasibility probe. Does not open a world or create entities.
[WorkbenchPluginAttribute(name: "Inspect world resource access", wbModules: {"ResourceManager"}, category: "[ME] Conflict Analyzer/Diagnostics")]
class ME_CA_WorldResourceProbe : WorkbenchPlugin
{
    override void RunCommandline() { Run(); }
    override void Run()
    {
        PrintFormat("[ME_CA_WORLD_RESOURCE] BEGIN version=%1", GetGame().GetBuildVersion());
        array<string> paths = {"worlds/MP/CTI_Campaign_HQC_Eden.ent", "worlds/MP/CTI_Campaign_HQC_Eden_Layers/default.layer", "worlds/Eden/Eden.ent"};
        foreach (string path : paths)
        {
            Resource holder = Resource.Load(path);
            if (!holder || !holder.GetResource())
            {
                PrintFormat("[ME_CA_WORLD_RESOURCE] RESOURCE_UNAVAILABLE path=%1", path);
                continue;
            }
            BaseContainer container = holder.GetResource().ToBaseContainer();
            if (!container)
            {
                PrintFormat("[ME_CA_WORLD_RESOURCE] CONTAINER_UNAVAILABLE path=%1", path);
                continue;
            }
            PrintFormat("[ME_CA_WORLD_RESOURCE] CONTAINER path=%1 class=%2", path, container.GetClassName());
        }
        Print("[ME_CA_WORLD_RESOURCE] COMPLETE");
    }
}
