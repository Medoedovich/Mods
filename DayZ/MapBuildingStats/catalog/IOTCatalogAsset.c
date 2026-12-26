class IOTCatalogAsset
{
    static array<string> ModelParts(string model)
    {
        model.ToLower();
        model.Replace("\\","/");
        array<string> raw = new array<string>;
        array<string> parts = new array<string>;
        model.Split("/",raw);
        foreach (string part : raw) { if (part != "") parts.Insert(part); }
        return parts;
    }

    // Resource families are a fallback when CE has no recorded placement.
    static int FamilyMask(string model)
    {
        array<string> parts = ModelParts(model);
        if (parts.Count() < 2 || parts[0] != "dz") return 0;
        string family = parts[1];
        if (family.IndexOf("_bliss") >= 0) return 2;
        if (family.IndexOf("_sakhal") >= 0) return 4;
        if (family.IndexOf("_takistan") >= 0) return 8;
        if (family == "worlds" && parts.Count() > 2)
        {
            if (parts[2] == "chernarusplus") return 1;
            if (parts[2] == "enoch") return 2;
            if (parts[2] == "sakhal") return 4;
            if (parts[2] == "nasdara") return 8;
        }
        if (family == "structures" || family == "plants" || family == "rocks" || family == "water") return 1;
        return 0;
    }

    static string Category(string model)
    {
        array<string> parts = ModelParts(model);
        if (parts.Count() < 3 || parts[0] != "dz") return "UNCATEGORIZED";
        string family = parts[1];
        if (family.IndexOf("plants") == 0) return "VEGETATION";
        if (family.IndexOf("rocks") == 0) return "ROCKS";
        if (family.IndexOf("water") == 0) return "WATER";
        if (family == "worlds") return "TERRAIN";
        if (family.IndexOf("structures") != 0) return "UNCATEGORIZED";
        string category = parts[2];
        if (category == "residential") return "RESIDENTIAL";
        if (category == "industrial") return "INDUSTRIAL";
        if (category == "military") return "MILITARY";
        if (category == "underground") return "UNDERGROUND";
        if (category == "wrecks") return "WRECKS";
        if (category == "furniture") return "FURNITURE";
        if (category == "roads") return "ROADS";
        if (category == "rail") return "RAIL";
        if (category == "walls") return "WALLS";
        if (category == "signs") return "SIGNS";
        if (category == "ruins") return "RUINS";
        if (category == "specific") return "SPECIFIC";
        if (category == "props") return "PROPS";
        if (category == "proxy_buildingparts") return "BUILDING_PARTS";
        return "UNCATEGORIZED";
    }

    static string ResidentialSubcategory(string model)
    {
        if (Category(model) != "RESIDENTIAL") return "OTHER";
        array<string> parts = ModelParts(model);
        if (parts.Count() < 5) return "OTHER";
        string folder = parts[3];
        string filename = parts[parts.Count() - 1];
        if (filename.IndexOf("city_") == 0 || folder == "city" || folder == "houseblocks") return "CITY";
        if (folder == "sheds" || folder == "shed") return "SHEDS";
        if (folder == "offices" || folder == "office") return "OFFICE";
        if (folder == "misc") return "MISC";
        if (folder == "houses" || folder == "house") return "HOUSE";
        if (folder == "tenements") return "TENEMENTS";
        if (folder == "stores") return "STORES";
        if (folder == "medical") return "MEDICAL";
        if (folder == "police") return "POLICE";
        if (folder == "schools") return "SCHOOLS";
        if (folder == "firedep") return "FIREDEP";
        if (folder == "bus") return "BUS";
        if (folder == "slums") return "SLUMS";
        if (folder == "platforms") return "PLATFORMS";
        if (folder == "terraces") return "TERRACES";
        return "OTHER";
    }

    static string ResidentialLabel(string subcategory)
    {
        string key = "RESIDENTIAL_SUB_" + subcategory;
        return IOTL.T(key);
    }

    static string IndustrialSubcategory(string model)
    {
        if (Category(model) != "INDUSTRIAL") return "OTHER";
        array<string> parts = ModelParts(model);
        if (parts.Count() < 5) return "OTHER";
        string folder = parts[3];
        string filename = parts[parts.Count() - 1];
        if (folder == "containers") return "CONTAINERS";
        if (folder == "cementworks") return "CEMENTWORKS";
        if (folder == "coalplant") return "COALPLANT";
        if (folder == "construction") return "CONSTRUCTION";
        if (folder == "dams" || folder == "dam") return "DAMS";
        if (folder == "farms")
        {
            if (filename.IndexOf("barn_") == 0) return "BARNS";
            return "FARMS";
        }
        if (folder == "garages") return "GARAGES";
        if (folder == "harbour") return "HARBOUR";
        if (folder == "houses")
        {
            if (filename.IndexOf("workshop") == 0 || filename.IndexOf("repair_center") == 0) return "WORKSHOPS";
            if (filename.IndexOf("factory") == 0) return "FACTORIES";
            return "BUILDINGS";
        }
        if (folder == "mines") return "MINES";
        if (folder == "pipes") return "PIPES";
        if (folder == "power" || folder == "powerplant" || folder == "dieselpowerplant" || folder == "windpowerplant" || folder == "solarpowerplant") return "POWER";
        if (folder == "quarry") return "QUARRIES";
        if (folder == "sawmills") return "SAWMILLS";
        if (folder == "sheds") return "SHEDS";
        if (folder == "smokestacks") return "SMOKESTACKS";
        if (folder == "tanks") return "TANKS";
        if (folder == "stockyard") return "STOCKYARDS";
        if (folder == "oilmine" || folder == "oilrefinery") return "OIL";
        if (folder == "irrigation") return "IRRIGATION";
        if (folder == "watertowers") return "WATERTOWERS";
        if (folder == "misc") return "MISC";
        return "OTHER";
    }

    static string IndustrialLabel(string subcategory)
    {
        string key = "INDUSTRIAL_SUB_"+subcategory;
        return IOTL.T(key);
    }

    static array<string> ResidentialFamilies(string subcategory)
    {
        if (subcategory == "HOUSE")
        {
            array<string> houses = {"HOUSE_1W","HOUSE_2W","HOUSE_1B","HOUSE_2B","HOUSE_1C","HOUSE_2C","HOUSE_3C","HOUSE_1M","HOUSE_2M","HOUSE_1S","HOUSE_2S","HOUSE_3S","PUBS","OTHER"};
            return houses;
        }
        if (subcategory == "CITY")
        {
            array<string> city = {"BLOCK_1F","BLOCK_2F","BLOCK_3F","BLOCK_5F","BLOCK_2C","BLOCK_3C","BLOCK_4C","HOSPITALS","POLICE","SCHOOLS","FIRESTATIONS","STORES","KIOSKS","OTHER"};
            return city;
        }
        return new array<string>;
    }

    static string ResidentialFamily(string model)
    {
        string subcategory = ResidentialSubcategory(model);
        if (subcategory != "HOUSE" && subcategory != "CITY") return "";
        array<string> parts = ModelParts(model);
        string filename = parts[parts.Count() - 1];
        if (subcategory == "HOUSE")
        {
            if (filename == "village_pub.p3d" || filename.IndexOf("house_1b01_pub") == 0) return "PUBS";
            array<string> houseFamilies = ResidentialFamilies(subcategory);
            foreach (string houseFamily : houseFamilies)
            {
                if (houseFamily.IndexOf("HOUSE_") != 0) continue;
                string housePrefix = houseFamily;
                housePrefix.ToLower();
                if (filename.IndexOf(housePrefix) == 0) return houseFamily;
            }
            return "OTHER";
        }
        if (subcategory == "CITY")
        {
            if (filename.IndexOf("city_hospital") == 0) return "HOSPITALS";
            if (filename.IndexOf("city_policestation") == 0) return "POLICE";
            if (filename.IndexOf("city_school") == 0) return "SCHOOLS";
            if (filename.IndexOf("city_firestation") == 0) return "FIRESTATIONS";
            if (filename.IndexOf("city_stand_") == 0) return "KIOSKS";
            if (filename.IndexOf("city_store") == 0) return "STORES";
            array<string> cityFamilies = ResidentialFamilies(subcategory);
            foreach (string cityFamily : cityFamilies)
            {
                if (cityFamily.IndexOf("BLOCK_") != 0) continue;
                string blockPrefix = "house"+cityFamily;
                blockPrefix.ToLower();
                if (filename.IndexOf(blockPrefix) == 0) return cityFamily;
            }
            return "OTHER";
        }
        return "";
    }

    static string ResidentialFamilyLabel(string subcategory, string family)
    {
        if (family.IndexOf("HOUSE_") == 0)
        {
            string houseSeries = family.Substring(6,family.Length() - 6);
            return IOTL.T("RESIDENTIAL_FAMILY_HOUSE")+" "+houseSeries;
        }
        if (family.IndexOf("BLOCK_") == 0)
        {
            string blockSeries = family.Substring(6,family.Length() - 6);
            return "HouseBlock "+blockSeries;
        }
        if (family == "OTHER")
        {
            if (subcategory == "CITY") return IOTL.T("RESIDENTIAL_FAMILY_OTHER_CITY");
            return IOTL.T("RESIDENTIAL_FAMILY_OTHER_HOUSE");
        }
        string key = "RESIDENTIAL_FAMILY_"+family;
        return IOTL.T(key);
    }

    static string SpecificSubcategory(string model)
    {
        if (Category(model) != "SPECIFIC") return "OTHER";
        array<string> parts = ModelParts(model);
        if (parts.Count() < 5) return "OTHER";
        string folder = parts[3];
        string filename = parts[parts.Count() - 1];
        if (folder == "castles" || folder == "castle" || folder == "palace") return "CASTLES";
        if (folder == "churches") return "CHURCHES";
        if (folder == "mosques" || folder == "minarets") return "MOSQUES";
        if (folder == "cemeteries" || folder == "cemetery" || folder == "cemetary" || folder == "mausolea") return "CEMETERIES";
        if (folder == "statues" || folder == "monuments") return "MONUMENTS";
        if (folder == "cultural")
        {
            if (filename.IndexOf("church") == 0 || filename.IndexOf("chapel") == 0) return "CHURCHES";
            if (filename.IndexOf("misc_calvary") == 0) return "CEMETERIES";
            if (filename.IndexOf("monument") == 0 || filename.IndexOf("statue") == 0) return "MONUMENTS";
            return "OTHER";
        }
        if (folder == "airfields" || folder == "airport") return "AIRFIELDS";
        if (folder == "cableway" || folder == "skilift") return "CABLEWAYS";
        if (folder == "camps" || folder == "refugeecamp" || folder == "tradtents") return "CAMPS";
        if (folder == "hotel" || folder == "villa" || folder == "caravanserai") return "HOTELS";
        if (folder == "fuelstation") return "FUELSTATIONS";
        if (folder == "prison") return "PRISONS";
        if (folder == "radio" || folder == "towers") return "RADIO";
        if (folder == "lunapark") return "AMUSEMENT";
        if (folder == "tribune") return "SPORTS";
        if (folder == "bazaar") return "MARKETS";
        if (folder == "bordercrossing") return "BORDERS";
        if (folder == "institute" || folder == "volcano") return "RESEARCH";
        if (folder == "forest") return "FOREST";
        if (folder == "deadbodies") return "REMAINS";
        if (folder == "maps") return "MAPS";
        return "OTHER";
    }

    static string SpecificLabel(string subcategory)
    {
        string key = "SPECIFIC_SUB_" + subcategory;
        return IOTL.T(key);
    }

    static string WreckSubcategory(string model)
    {
        if (Category(model) != "WRECKS") return "OTHER";
        array<string> parts = ModelParts(model);
        if (parts.Count() > 4)
        {
            string folder = parts[3];
            if (folder == "vehicles" || folder == "wheeled" || folder == "tracked") return "VEHICLES";
            if (folder == "aircraft") return "AIRCRAFT";
            if (folder == "ships") return "SHIPS";
            if (folder == "trains") return "TRAINS";
        }
        // Sakhal also stores wreck models directly in its wrecks directory.
        if (parts.Count() == 4 && parts[1] == "structures_sakhal")
        {
            string filename = parts[3];
            if (filename.IndexOf("boat_") == 0 || filename.IndexOf("ship_") == 0 || filename.IndexOf("submarine_") == 0 || filename.IndexOf("patrolboat_") == 0) return "SHIPS";
            if (filename.IndexOf("static_an2") == 0 || filename.IndexOf("static_mi8") == 0 || filename.IndexOf("wreck_mi8") == 0) return "AIRCRAFT";
            if (filename.IndexOf("wreck_sed") == 0) return "VEHICLES";
        }
        return "OTHER";
    }

    static string VehicleSubcategory(string model)
    {
        if (WreckSubcategory(model) != "VEHICLES") return "OTHER";
        array<string> parts = ModelParts(model);
        string filename = parts[parts.Count() - 1];
        if (filename.IndexOf("wreck_truck") == 0 || filename.IndexOf("wreck_v3s") == 0 || filename.IndexOf("wreck_ural") == 0 || filename.IndexOf("wreck_armedural") == 0 || filename.IndexOf("wreck_mtvr") == 0 || filename.IndexOf("wreck_mining_haultruck") == 0) return "TRUCK";
        if (filename.IndexOf("wreck_sed") == 0) return "SEDAN";
        if (filename.IndexOf("wreck_offroad") == 0 || filename.IndexOf("wreck_hb01") == 0 || filename.IndexOf("wreck_uaz") == 0 || filename.IndexOf("wreck_hmmwv") == 0 || filename.IndexOf("wreck_lr_") == 0) return "OFFROAD";
        if (filename.IndexOf("wreck_hb02") == 0) return "HATCHBACK";
        return "OTHER";
    }

    static string VehicleLabel(string vehicleType)
    {
        string key = "VEHICLE_TYPE_" + vehicleType;
        return IOTL.T(key);
    }

    static string WreckLabel(string subcategory)
    {
        string key = "WRECK_SUB_" + subcategory;
        return IOTL.T(key);
    }

    static string CategoryLabel(string category)
    {
        string key = "CATEGORY_" + category;
        return IOTL.T(key);
    }
}
