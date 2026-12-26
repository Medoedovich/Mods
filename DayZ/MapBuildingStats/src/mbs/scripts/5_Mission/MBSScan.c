// Map Building Stats, independent of Proxy Placement Tool.
class MBSCount
{
    string Classname;
    string Model;
    int Count;
}

class MBSResult
{
    int SchemaVersion = 2;
    string CollectorVersion = "0.2.0";
    string Status = "RUNNING";
    string WorldName;
    string GameVersion;
    string Scope = "Engine-queryable Building/House objects with origins inside terrain bounds; unnamed DZ structures resource-family models reported separately";
    string CESourcePath;
    int WorldSize;
    int CellSize;
    int Cells;
    int CompletedCells;
    int BuildingInstances;
    int UnnamedStructureInstances;
    int QueryResults;
    int DuplicateResults;
    float ElapsedSeconds;
    bool InstalledCECaptured;
    ref array<ref MBSCount> Buildings = new array<ref MBSCount>;
    ref array<ref MBSCount> UnnamedStructures = new array<ref MBSCount>;
}

class MBSScan
{
    protected static ref MBSScan s_Instance;
    protected ref MBSResult m_Result;
    protected ref map<string,ref MBSCount> m_Counts;
    protected ref map<string,ref MBSCount> m_Unnamed;
    protected ref map<string,bool> m_BuildingClasses;
    protected ref map<Object,bool> m_Seen;
    protected ref array<Object> m_Objects;
    protected ref array<CargoBase> m_Cargos;
    protected FileHandle m_Instances;
    protected FileHandle m_UnnamedInstances;
    protected string m_Directory;
    protected int m_Cell;
    protected int m_Side;
    protected int m_Pass;
    protected float m_Start;

    static void Start()
    {
        if (s_Instance) return;
        s_Instance = new MBSScan;
        s_Instance.Begin(1,512);
    }

    protected void Begin(int pass, int cellSize)
    {
        string worldName = GetGame().GetWorldName();
        worldName.ToLower();
        if (worldName != "chernarusplus" && worldName != "enoch" && worldName != "sakhal" && worldName != "nasdara")
        {
            PrintToRPT("[MBS] UNSUPPORTED_WORLD: " + worldName);
            return;
        }
        m_Pass = pass;
        MakeDirectory("$profile:MapBuildingStats");
        m_Directory = "$profile:MapBuildingStats/pass" + pass.ToString() + "/";
        MakeDirectory(m_Directory);
        m_Result = new MBSResult;
        m_Result.WorldName = worldName;
        GetGame().GetVersion(m_Result.GameVersion);
        m_Result.WorldSize = GetGame().GetWorld().GetWorldSize();
        m_Result.CellSize = cellSize;
        m_Side = Math.Ceil(m_Result.WorldSize / (cellSize * 1.0));
        m_Result.Cells = m_Side * m_Side;
        m_Cell = 0;
        m_Start = GetGame().GetTickTime();
        m_Counts = new map<string,ref MBSCount>;
        m_Unnamed = new map<string,ref MBSCount>;
        m_BuildingClasses = new map<string,bool>;
        m_Seen = new map<Object,bool>;
        m_Objects = new array<Object>;
        m_Cargos = new array<CargoBase>;
        m_Instances = OpenFile(m_Directory + "instances.csv",FileMode.WRITE);
        m_UnnamedInstances = OpenFile(m_Directory + "unnamed-instances.csv",FileMode.WRITE);
        if (!m_Instances || !m_UnnamedInstances)
        {
            Fail("Cannot open instance exports");
            return;
        }
        FPrintln(m_Instances,"Classname,Model,X,Y,Z");
        FPrintln(m_UnnamedInstances,"Model,X,Y,Z");
        CaptureCE();
        SaveProgress();
        PrintToRPT("[MBS] START pass=" + pass.ToString() + " cells=" + m_Result.Cells.ToString());
        GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(Step,25,false);
    }

    protected void CaptureCE()
    {
        m_Result.CESourcePath = "DZ\\worlds\\"+m_Result.WorldName+"\\ce\\mapgrouppos.xml";
        FileHandle source = OpenFile(m_Result.CESourcePath,FileMode.READ);
        if (!source) return;
        string content;
        int bytes = ReadFile(source,content,16000000);
        CloseFile(source);
        if (bytes <= 0 || bytes >= 16000000 || !content.Contains("</map>")) return;
        FileHandle target = OpenFile(m_Directory + "installed-mapgrouppos.xml",FileMode.WRITE);
        if (!target) return;
        FPrint(target,content);
        CloseFile(target);
        m_Result.InstalledCECaptured = true;
    }

    protected string Quote(string value)
    {
        value.Replace("\"","\"\"");
        return "\"" + value + "\"";
    }

    protected void Step()
    {
        int column = m_Cell % m_Side;
        int row = m_Cell / m_Side;
        // Reverse traversal in the validation pass as well as changing cell size.
        if (m_Pass == 2)
        {
            column = m_Side - 1 - column;
            row = m_Side - 1 - row;
        }
        float x0 = column * m_Result.CellSize;
        float z0 = row * m_Result.CellSize;
        float x1 = Math.Min(x0 + m_Result.CellSize,m_Result.WorldSize);
        float z1 = Math.Min(z0 + m_Result.CellSize,m_Result.WorldSize);
        vector center = Vector((x0+x1)*0.5,0,(z0+z1)*0.5);
        // 2D circle, covering the whole ownership cell regardless of altitude.
        float radius = Math.Sqrt((x1-x0)*(x1-x0)+(z1-z0)*(z1-z0))*0.5+1;
        m_Objects.Clear();
        m_Cargos.Clear();
        GetGame().GetObjectsAtPosition(center,radius,m_Objects,m_Cargos);
        m_Result.QueryResults += m_Objects.Count();
        foreach (Object object : m_Objects)
        {
            if (!object) continue;
            vector position = object.GetPosition();
            if (position[0] < x0 || position[2] < z0 || position[0] > x1 || position[2] > z1) continue;
            if (position[0] == x1 && column < (m_Side - 1)) continue;
            if (position[2] == z1 && row < (m_Side - 1)) continue;
            string classname = object.GetType();
            string model;
            MBSCount count;
            if (classname != "")
            {
                bool building;
                if (!m_BuildingClasses.Find(classname,building))
                {
                    building = object.IsBuilding() || GetGame().IsKindOf(classname,"House");
                    m_BuildingClasses.Set(classname,building);
                }
                if (!building) continue;
                if (m_Seen.Contains(object))
                {
                    m_Result.DuplicateResults++;
                    continue;
                }
                m_Seen.Insert(object,true);
                if (!m_Counts.Find(classname,count))
                {
                    count = new MBSCount;
                    count.Classname = classname;
                    GetGame().ConfigGetText("CfgVehicles " + classname + " model",model);
                    count.Model = model;
                    m_Counts.Insert(classname,count);
                    m_Result.Buildings.Insert(count);
                }
                count.Count++;
                m_Result.BuildingInstances++;
                FPrintln(m_Instances,Quote(classname)+","+Quote(count.Model)+","+position[0].ToString()+","+position[1].ToString()+","+position[2].ToString());
            }
            else
            {
                model = object.GetShapeName();
                string normalized = model;
                normalized.ToLower();
                normalized.Replace("/","\\");
                bool structureModel = normalized.IndexOf("dz\\structures\\") == 0 || normalized.IndexOf("dz\\structures_") == 0;
                structureModel = structureModel || normalized.IndexOf("\\dz\\structures\\") == 0 || normalized.IndexOf("\\dz\\structures_") == 0;
                if (!structureModel) continue;
                if (m_Seen.Contains(object)) continue;
                m_Seen.Insert(object,true);
                if (!m_Unnamed.Find(model,count))
                {
                    count = new MBSCount;
                    count.Model = model;
                    m_Unnamed.Insert(model,count);
                    m_Result.UnnamedStructures.Insert(count);
                }
                count.Count++;
                m_Result.UnnamedStructureInstances++;
                FPrintln(m_UnnamedInstances,Quote(model)+","+position[0].ToString()+","+position[1].ToString()+","+position[2].ToString());
            }
        }
        m_Cell++;
        m_Result.CompletedCells = m_Cell;
        if (m_Cell % 100 == 0)
        {
            SaveProgress();
            PrintToRPT("[MBS] PROGRESS pass="+m_Pass.ToString()+" cells="+m_Cell.ToString()+"/"+m_Result.Cells.ToString()+" buildings="+m_Result.BuildingInstances.ToString());
        }
        if (m_Cell < m_Result.Cells) GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(Step,25,false);
        else Finish();
    }

    protected void CloseExports()
    {
        if (m_Instances) CloseFile(m_Instances);
        if (m_UnnamedInstances) CloseFile(m_UnnamedInstances);
    }

    protected void Fail(string reason)
    {
        CloseExports();
        m_Result.Status = "FAILED: " + reason;
        SaveProgress();
        PrintToRPT("[MBS] " + m_Result.Status);
    }

    protected void SaveProgress()
    {
        m_Result.ElapsedSeconds = GetGame().GetTickTime()-m_Start;
        JsonSerializer serializer = new JsonSerializer;
        string content;
        if (!serializer.WriteToString(m_Result,true,content))
        {
            PrintToRPT("[MBS] SAVE_FAILED: serialization");
            return;
        }
        FileHandle output = OpenFile(m_Directory+"scan.json",FileMode.WRITE);
        if (!output)
        {
            PrintToRPT("[MBS] SAVE_FAILED: file open");
            return;
        }
        FPrint(output,content);
        CloseFile(output);
    }

    protected void Finish()
    {
        CloseExports();
        m_Result.Status = "COMPLETE";
        SaveProgress();
        PrintToRPT("[MBS] COMPLETE pass="+m_Pass.ToString()+" buildings="+m_Result.BuildingInstances.ToString()+" classes="+m_Result.Buildings.Count().ToString());
        // A second tessellation checks boundary ownership and query consistency.
        if (m_Pass == 1) GetGame().GetCallQueue(CALL_CATEGORY_SYSTEM).CallLater(Begin,1000,false,2,384);
    }
}
