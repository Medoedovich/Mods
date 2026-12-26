# Nasdara: map classes without CE placements

**8,950 Building/House objects · 197 exact classnames · 11 categories · 35 groups.**

Counts come from an independent scan of the loaded terrain, verified by two matching grid passes. Building/House is a broad engine family which includes buildings, lamps, gates and stream segments. Unnamed models are counted separately and excluded from this ranking. See the [map scan and CE comparison (Russian)](REPORT.ru.md) for scope and limitations.

This list includes only classes found on the map with **zero entries in the captured `mapgrouppos.xml`** (`MapCount > 0`, `CECount = 0`). It is a list to review for possible loot-layout work, not a finding that loot is missing by mistake. Classes with only some unmatched placements are excluded from this class-level list.

This filter does not check whether a prototype already exists in `mapgroupproto.xml`, whether the model has a suitable loot surface, or whether the object is intended to hold loot. All groups remain visible, including gates, lamps and stream segments. Before creating a layout, inspect the model and the existing prototype definitions. [Full per-class comparison](ce-comparison.csv) · [Map positions without a matching CE placement](map-without-ce.csv).

Groups follow the same hierarchy and order as Proxy Placement Tool: category → subcategory → family → exact classname. Group labels use the editor's English translations and are determined from model paths. Classnames are sorted by descending count within each final group. Colour and damage variants remain separate.

Downloads: [grouped CSV](classes-without-ce.en.csv), [group totals](groups-without-ce.en.csv), [category totals](categories-without-ce.en.csv), [overall map/CE ranking](buildings.csv), [validation metadata](grouping-source.no-ce.en.json).

Validation: all 197 classnames appear in exactly one final group; the total remains 8,950. The grouping rules pass 43 existing editor reference checks. Model sources and checksums are recorded in the [catalog snapshot](../../inputs/nasdara-catalog-groups.json).

[Russian version](REPORT-NO-CE.ru.md).

## Category totals

| Category | Classnames | Building/House objects | Groups |
|---|---:|---:|---:|
| Residential | 10 | 757 | 3 |
| Industrial | 65 | 2118 | 14 |
| Military | 11 | 67 | 1 |
| Wrecks | 25 | 634 | 5 |
| Roads | 18 | 33 | 1 |
| Walls | 37 | 2094 | 1 |
| Ruins | 6 | 116 | 1 |
| Specific | 15 | 92 | 6 |
| Props | 1 | 12 | 1 |
| Rocks | 6 | 2983 | 1 |
| Uncategorized | 3 | 44 | 1 |

## Residential — 757 placements, 10 classnames

### Misc — 567 placements, 7 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Mobile` | 332 |
| 2 | `Land_Misc_Table_Market_Spawn` | 89 |
| 3 | `Land_Misc_FireBarrel_Green` | 51 |
| 4 | `Land_Misc_FireBarrel_Red` | 35 |
| 5 | `Land_Misc_FireBarrel_Blue` | 28 |
| 6 | `Land_Misc_FireBarrel_Yellow` | 27 |
| 7 | `Land_Misc_DogHouse` | 5 |

### House — 122 placements, 1 classnames

#### House 1S — 122 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_House_1S2` | 122 |

### Stores — 68 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Market1` | 39 |
| 2 | `Land_Market2` | 29 |

## Industrial — 2118 placements, 65 classnames

### Farm buildings — 32 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Farm_WaterTower_Small` | 28 |
| 2 | `Land_Farm_Hopper` | 4 |

### Cement works — 2 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_CementWorks_MillA` | 1 |
| 2 | `Land_CementWorks_SiloBig1B` | 1 |

### Garages — 9 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 9 |

### Mines — 12 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Mine_Building_Yellow` | 12 |

### Oil facilities — 241 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Desert_DieselPowerPlant_Tank_Big` | 82 |
| 2 | `Land_Oil_Pump` | 70 |
| 3 | `Land_Desert_DieselPowerPlant_Tank_Small` | 68 |
| 4 | `Land_Desert_Smokestack_Metal` | 9 |
| 5 | `Land_DistillationTower_Thick_High` | 7 |
| 6 | `Land_DistillationTower_Thin_Low` | 5 |

### Power facilities — 10 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_WindPowerPlant_Grey` | 6 |
| 2 | `Land_SolarPowerPlant_Tower_Old` | 4 |

### Harbours and piers — 17 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_MooringBuoyNasdara` | 13 |
| 2 | `Land_Pier_Concrete5_Ladder` | 4 |

### Dams — 13 placements, 7 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_KirovDam_Penstock_Connector` | 6 |
| 2 | `Land_KirovDam_Statue_Walkway_A` | 2 |
| 3 | `Land_KirovDam_Overflow_Top` | 1 |
| 4 | `Land_KirovDam_PowerPlant_Base_A` | 1 |
| 5 | `Land_KirovDam_Statue_A` | 1 |
| 6 | `Land_KirovDam_Statue_Staircase` | 1 |
| 7 | `Land_KirovDam_Statue_Walkway_B` | 1 |

### Irrigation — 1466 placements, 20 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_IrrigationTunnel_12m_01` | 514 |
| 2 | `Land_IrrigationTunnel_36m_02` | 248 |
| 3 | `Land_IrrigationTunnel_36m_Down_02` | 137 |
| 4 | `Land_IrrigationTunnel_Entrance_01` | 135 |
| 5 | `Land_IrrigationTunnel_12m_03` | 65 |
| 6 | `Land_IrrigationTunnel_12m_02` | 63 |
| 7 | `Land_IrrigationTunnel_36m_01` | 60 |
| 8 | `Land_IrrigationTunnel_Collapsed_01` | 53 |
| 9 | `Land_IrrigationTunnel_12m_Right_01` | 49 |
| 10 | `Land_IrrigationTunnel_12m_Left_01` | 44 |
| 11 | `Land_IrrigationTunnel_End_01` | 32 |
| 12 | `Land_IrrigationTunnel_Start_01` | 18 |
| 13 | `Land_IrrigationTunnel_Merge_01` | 17 |
| 14 | `Land_IrrigationTunnel_36m_Down_01` | 8 |
| 15 | `Land_IrrigationTunnel_36m_03` | 6 |
| 16 | `Land_IrrigationTunnel_12m_Right_02` | 5 |
| 17 | `Land_IrrigationTunnel_Split_01` | 5 |
| 18 | `Land_IrrigationTunnel_12m_Left_02` | 4 |
| 19 | `Land_IrrigationTunnel_12m_Right_03` | 2 |
| 20 | `Land_IrrigationTunnel_36m_Down_03` | 1 |

### Water towers — 30 placements, 9 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_WaterTower_Small_01` | 7 |
| 2 | `Land_WaterTower_Medium_02` | 6 |
| 3 | `Land_WaterTower_Medium_03` | 5 |
| 4 | `Land_WaterTower_Medium_01_Dam` | 4 |
| 5 | `Land_WaterTower_Small_01_Dam` | 4 |
| 6 | `Land_WaterTower_Large_01_Dam` | 1 |
| 7 | `Land_WaterTower_Large_02` | 1 |
| 8 | `Land_WaterTower_Medium_02_Dam` | 1 |
| 9 | `Land_WaterTower_Medium_03_Dam` | 1 |

### Storage tanks — 137 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 77 |
| 2 | `Land_Tank_Big` | 47 |
| 3 | `Land_Tank_Big3` | 8 |
| 4 | `Land_Tank_Big2` | 5 |

### Pipes — 136 placements, 7 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Desert_Pipe_Big_CornerL` | 31 |
| 2 | `Land_Desert_Pipe_Big_Ground2` | 26 |
| 3 | `Land_Desert_Pipe_Big_Ground1` | 25 |
| 4 | `Land_Desert_Pipe_Big_CornerR` | 22 |
| 5 | `Land_Desert_Pipe_Big_18m_Ladder` | 19 |
| 6 | `Land_Desert_Pipe_Big_BuildL` | 9 |
| 7 | `Land_Desert_Pipe_Big_BuildR` | 4 |

### Smokestacks — 9 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 9 |

### Miscellaneous — 4 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 4 |

## Military — 67 placements, 11 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 30 |
| 2 | `Land_Mil_Antena_K7` | 13 |
| 3 | `Land_Mil_Tent_Big2_Desert_Dam` | 8 |
| 4 | `Land_Mil_Radar_Mobile1` | 4 |
| 5 | `Land_RocketBase_FuelingStation` | 3 |
| 6 | `Land_Container_1Mo_IONd` | 2 |
| 7 | `Land_Mil_Radar_Mobile2` | 2 |
| 8 | `Land_Mil_Radar_Mobile3` | 2 |
| 9 | `Land_Container_1Moh_IONd` | 1 |
| 10 | `Land_Mil_ControlTower_East` | 1 |
| 11 | `Land_RocketBase_LaunchControl` | 1 |

## Wrecks — 634 placements, 25 classnames

### Ground vehicles — 620 placements, 19 classnames

#### Truck — 290 placements, 7 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Truck02_White` | 106 |
| 2 | `Land_Wreck_Truck02_Yellow` | 98 |
| 3 | `Land_Wreck_URAL_Chassis_TK` | 65 |
| 4 | `Land_Wreck_ArmedURAL_TK` | 10 |
| 5 | `Land_Wreck_V3S` | 5 |
| 6 | `Land_Wreck_Truck02_Green` | 4 |
| 7 | `Land_Wreck_Truck02_Blue` | 2 |

#### Offroad — 12 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_LR_TK` | 7 |
| 2 | `Land_Wreck_LR_Armed_TK` | 5 |

#### Other ground vehicles — 318 placements, 10 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 75 |
| 2 | `Land_Wreck_Pickup01_Armed_TK` | 55 |
| 3 | `Land_Wreck_Trailer_Closed` | 53 |
| 4 | `Land_Wreck_Trailer_Double_Tanker_White` | 48 |
| 5 | `Land_Wreck_Bradley` | 29 |
| 6 | `Land_Wreck_Trailer_Double_Tanker_Red` | 27 |
| 7 | `Land_Wreck_BTR70_TK` | 23 |
| 8 | `Land_Wreck_SCUDLauncher_Loaded` | 6 |
| 9 | `Land_Wreck_Trailer_Double_TarpC_White` | 1 |
| 10 | `Land_Wreck_Trailer_Double_TarpC_Yellow` | 1 |

### Aircraft — 8 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_Body` | 5 |
| 2 | `Land_Static_An2_TK` | 2 |
| 3 | `Land_Wreck_C130J_2` | 1 |

### Ships and boats — 6 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Boat_Small8_Red` | 3 |
| 2 | `Land_Boat_Small8_Blue` | 2 |
| 3 | `Land_Boat_Small10_Red` | 1 |

## Roads — 33 placements, 18 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tunnel_Single_Straight_15m` | 6 |
| 2 | `Land_Tunnel_Bend_Left` | 3 |
| 3 | `Land_Tunnel_Emergency_Stop_01` | 3 |
| 4 | `Land_Tunnel_Entrance` | 3 |
| 5 | `Land_Tunnel_Collapsed_Obstacle` | 2 |
| 6 | `Land_Tunnel_Single_Collapsed` | 2 |
| 7 | `Land_Tunnel_Single_Emergency_Stop` | 2 |
| 8 | `Land_Tunnel_Straight_50m` | 2 |
| 9 | `Land_Tunnel_Collapsed` | 1 |
| 10 | `Land_Tunnel_Connected_01` | 1 |
| 11 | `Land_Tunnel_Connected_02` | 1 |
| 12 | `Land_Tunnel_Connected_03` | 1 |
| 13 | `Land_Tunnel_Emergency_Stop_02` | 1 |
| 14 | `Land_Tunnel_Emergency_Stop_03` | 1 |
| 15 | `Land_Tunnel_Entrance_Collapsed` | 1 |
| 16 | `Land_Tunnel_Single_2_Collapsed` | 1 |
| 17 | `Land_Tunnel_Straight_10m` | 1 |
| 18 | `Land_Tunnel_Straight_15m` | 1 |

## Walls — 2094 placements, 37 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Gate_M1` | 435 |
| 2 | `Land_Gate_Stone` | 338 |
| 3 | `Land_Gate_Small_Blue` | 185 |
| 4 | `Land_Gate_Tall_Blue` | 148 |
| 5 | `Land_Wall_BackAlley_01_l_gate_F` | 123 |
| 6 | `Land_Gate_Tall_Blue2` | 96 |
| 7 | `Land_Wall_FenForest_Gate` | 70 |
| 8 | `Land_Gate_Small_Yellow` | 63 |
| 9 | `Land_Gate_Small_Green` | 61 |
| 10 | `Land_Wall_Gate_Fen3` | 60 |
| 11 | `Land_Gate_Small_Red` | 53 |
| 12 | `Land_Wall_Gate_Tin6_2` | 49 |
| 13 | `Land_Wall_Gate_Fen4` | 47 |
| 14 | `Land_Wall_Gate_Village` | 41 |
| 15 | `Land_Wall_Gate_Ind2A_L` | 35 |
| 16 | `Land_Wall_Gate_Ind1_L` | 33 |
| 17 | `Land_Wall_Gate_Ind1_R` | 31 |
| 18 | `Land_Wall_Gate_Ind2A_R` | 30 |
| 19 | `Land_Wall_Gate_Ind2B_L` | 28 |
| 20 | `Land_Wall_Gate_Tin6_1` | 26 |
| 21 | `Land_Wall_Gate_Ind2B_R` | 24 |
| 22 | `Land_Wall_Gate_FenG` | 15 |
| 23 | `Land_Wall_Gate_Village_Green` | 13 |
| 24 | `Land_Wall_Gate_Village_Red` | 13 |
| 25 | `Land_Wall_Gate_Ind2Rail_L` | 12 |
| 26 | `Land_Gate_Tall_Yellow` | 10 |
| 27 | `Land_Gate_Tall_Red` | 9 |
| 28 | `Land_Wall_Gate_Ind2Rail_R` | 9 |
| 29 | `Land_Gate_Tall_Green` | 8 |
| 30 | `Land_Gate_Tall_Yellow2` | 7 |
| 31 | `Land_Gate_Tall_Green2` | 5 |
| 32 | `Land_Wall_Gate_Fen2_R` | 5 |
| 33 | `Land_Gate_Tall_Red2` | 4 |
| 34 | `Land_Wall_Gate_Fen2_L` | 4 |
| 35 | `Land_Wall_Gate_FenR` | 2 |
| 36 | `Land_Wall_Gate_Wood1` | 1 |
| 37 | `Land_Wall_Gate_Wood2` | 1 |

## Ruins — 116 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Ruin_Slum_House4` | 37 |
| 2 | `Land_Ruin_Slum_House2` | 26 |
| 3 | `Land_Ruin_Slum_House3` | 20 |
| 4 | `Land_Ruin_Chimney` | 16 |
| 5 | `Land_Ruin_Shed_Closed2` | 14 |
| 6 | `Land_Ruin_Camp_House` | 3 |

## Specific — 92 placements, 15 classnames

### Castles and palaces — 9 placements, 9 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_TajbegPalace_BasementCell` | 1 |
| 2 | `Land_TajbegPalace_Platform_01` | 1 |
| 3 | `Land_TajbegPalace_Platform_02` | 1 |
| 4 | `Land_TajbegPalace_Platform_03` | 1 |
| 5 | `Land_TajbegPalace_Platform_04` | 1 |
| 6 | `Land_TajbegPalace_Platform_05` | 1 |
| 7 | `Land_TajbegPalace_Platform_06` | 1 |
| 8 | `Land_TajbegPalace_Platform_07` | 1 |
| 9 | `Land_TajbegPalace_Platform_08` | 1 |

### Mosques and minarets — 5 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Minaret2` | 5 |

### Cemeteries and crosses — 5 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Mausoleum_Small2_Dam` | 5 |

### Monuments and statues — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 1 |

### Fuel stations — 69 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Takistan` | 69 |

### Radio and TV facilities — 3 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tower_TC3_Red` | 2 |
| 2 | `Land_Tower_TC3_Grey` | 1 |

## Props — 12 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_WaterWell_Brick` | 12 |

## Rocks — 2983 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_ErodedEmbankment_01_dirt_straight` | 1180 |
| 2 | `Land_ErodedEmbankment_01_dirt_wave` | 796 |
| 3 | `Land_ErodedEmbankment_01_grass_straight` | 550 |
| 4 | `Land_ErodedEmbankment_01_grass_wave` | 241 |
| 5 | `Land_ErodedEmbankment_01_dirt_turn` | 181 |
| 6 | `Land_ErodedEmbankment_01_grass_turn` | 35 |

## Uncategorized — 44 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `BunkerBroadcastProxy` | 23 |
| 2 | `EffectArea` | 15 |
| 3 | `ContaminatedArea_Static` | 6 |
