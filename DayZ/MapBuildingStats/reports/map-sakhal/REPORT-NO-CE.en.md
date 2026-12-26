# Sakhal: map classes without CE placements

**3,032 Building/House objects · 137 exact classnames · 9 categories · 26 groups.**

Counts come from an independent scan of the loaded terrain, verified by two matching grid passes. Building/House is a broad engine family which includes buildings, lamps, gates and stream segments. Unnamed models are counted separately and excluded from this ranking. See the [map scan and CE comparison (Russian)](REPORT.ru.md) for scope and limitations.

This list includes only classes found on the map with **zero entries in the captured `mapgrouppos.xml`** (`MapCount > 0`, `CECount = 0`). It is a list to review for possible loot-layout work, not a finding that loot is missing by mistake. Classes with only some unmatched placements are excluded from this class-level list.

This filter does not check whether a prototype already exists in `mapgroupproto.xml`, whether the model has a suitable loot surface, or whether the object is intended to hold loot. All groups remain visible, including gates, lamps and stream segments. Before creating a layout, inspect the model and the existing prototype definitions. [Full per-class comparison](ce-comparison.csv) · [Map positions without a matching CE placement](map-without-ce.csv).

Groups follow the same hierarchy and order as Proxy Placement Tool: category → subcategory → family → exact classname. Group labels use the editor's English translations and are determined from model paths. Classnames are sorted by descending count within each final group. Colour and damage variants remain separate.

Downloads: [grouped CSV](classes-without-ce.en.csv), [group totals](groups-without-ce.en.csv), [category totals](categories-without-ce.en.csv), [overall map/CE ranking](buildings.csv), [validation metadata](grouping-source.no-ce.en.json).

Validation: all 137 classnames appear in exactly one final group; the total remains 3,032. The grouping rules pass 43 existing editor reference checks. Model sources and checksums are recorded in the [catalog snapshot](../../inputs/sakhal-catalog-groups.json).

[Russian version](REPORT-NO-CE.ru.md).

## Category totals

| Category | Classnames | Building/House objects | Groups |
|---|---:|---:|---:|
| Residential | 9 | 444 | 1 |
| Industrial | 41 | 585 | 10 |
| Military | 10 | 189 | 1 |
| Wrecks | 15 | 389 | 5 |
| Walls | 36 | 996 | 1 |
| Signs | 6 | 39 | 1 |
| Ruins | 11 | 292 | 1 |
| Specific | 8 | 48 | 5 |
| Uncategorized | 1 | 50 | 1 |

## Residential — 444 placements, 9 classnames

### Misc — 444 placements, 9 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Mobile` | 180 |
| 2 | `Land_OutsideThermometer_1` | 60 |
| 3 | `Land_OutsideThermometer` | 55 |
| 4 | `Land_OutsideThermometer_2_wall` | 54 |
| 5 | `Land_OutsideThermometer_2` | 39 |
| 6 | `Land_Misc_FireBarrel_Blue` | 14 |
| 7 | `Land_Misc_FireBarrel_Green` | 14 |
| 8 | `Land_Misc_FireBarrel_Red` | 14 |
| 9 | `Land_Misc_FireBarrel_Yellow` | 14 |

## Industrial — 585 placements, 41 classnames

### Farm buildings — 6 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Farm_WaterTower_Small` | 4 |
| 2 | `Land_Farm_Hopper` | 2 |

### Cement works — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_CementWorks_MillA` | 1 |

### Garages — 7 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 7 |

### Power facilities — 25 placements, 8 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Geoplant_Well_Round` | 10 |
| 2 | `Land_Geoplant_Well_Edgy` | 9 |
| 3 | `Land_Geoplant_MainHall_Left` | 1 |
| 4 | `Land_Geoplant_MainHall_Right` | 1 |
| 5 | `Land_Geoplant_MaintenanceHall_Corridor` | 1 |
| 6 | `Land_Geoplant_OpenTank` | 1 |
| 7 | `Land_Geoplant_PowerHall_Corridor` | 1 |
| 8 | `Land_Geoplant_PowerHall_Pole` | 1 |

### Harbours and piers — 255 placements, 11 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Buoy` | 76 |
| 2 | `Land_MooringBuoy` | 70 |
| 3 | `Land_Pier_Concrete5_Ladder` | 42 |
| 4 | `Land_Pier_Concrete4_Ladders` | 23 |
| 5 | `Land_Pier_Wooden3_Ladder` | 16 |
| 6 | `Land_Pier_Crane2_Base` | 13 |
| 7 | `Land_Pier_Floating_50m` | 6 |
| 8 | `Land_DryDock_End` | 4 |
| 9 | `Land_DryDock_Middle` | 2 |
| 10 | `Land_Pier_Floating_Bridge` | 2 |
| 11 | `Land_Pier_Crane_Submarine` | 1 |

### Stockyards — 22 placements, 5 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Conveyor_End` | 9 |
| 2 | `Land_Stockyard_Reclaimer` | 7 |
| 3 | `Land_Stockyard_Crusher` | 2 |
| 4 | `Land_Stockyard_Shiploader` | 2 |
| 5 | `Land_Stockyard_Shiploader_Arm` | 2 |

### Storage tanks — 98 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 47 |
| 2 | `Land_Tank_Big` | 36 |
| 3 | `Land_Tank_Big2` | 8 |
| 4 | `Land_Tank_Big3` | 7 |

### Pipes — 49 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerL` | 20 |
| 2 | `Land_Pipe_Big_CornerR` | 13 |
| 3 | `Land_Pipe_Big_Ground1` | 6 |
| 4 | `Land_Pipe_Big_BuildR` | 4 |
| 5 | `Land_Pipe_Big_BuildL` | 3 |
| 6 | `Land_Pipe_Big_Ground2` | 3 |

### Smokestacks — 6 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |

### Miscellaneous — 116 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static_Frozen` | 69 |
| 2 | `Land_Misc_Through_Trailer_Frozen` | 47 |

## Military — 189 placements, 10 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Roadblock_Table` | 102 |
| 2 | `Land_Mil_Tower_Small` | 59 |
| 3 | `Land_Mil_CamoNet_Roof_east` | 10 |
| 4 | `Land_Mil_ReinforcedTank1_Sakhal` | 4 |
| 5 | `Land_Mil_ReinforcedTank2_Sakhal` | 4 |
| 6 | `Land_Mil_Radome_Small` | 3 |
| 7 | `Land_WarheadStorage_Entrance` | 2 |
| 8 | `Land_WarheadStorage_Entrance_Roof` | 2 |
| 9 | `Land_WarheadStorage_Top` | 2 |
| 10 | `Land_Mil_Antena_K7` | 1 |

## Wrecks — 389 placements, 15 classnames

### Ground vehicles — 248 placements, 6 classnames

#### Truck — 19 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_V3S` | 19 |

#### Offroad — 69 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 69 |

#### Other ground vehicles — 160 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Trailer_Closed` | 84 |
| 2 | `Land_Wreck_Tractor` | 69 |
| 3 | `Land_Wreck_Harverster` | 5 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 2 |

### Aircraft — 2 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Static_An2` | 2 |

### Ships and boats — 139 placements, 8 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Boat_Small8_Blue` | 50 |
| 2 | `Land_Boat_Small8_Red` | 44 |
| 3 | `Land_Boat_Small4` | 16 |
| 4 | `Land_Boat_Small5` | 14 |
| 5 | `Land_Boat_Small6` | 9 |
| 6 | `Land_Submarine_Back` | 2 |
| 7 | `Land_Submarine_Front` | 2 |
| 8 | `Land_Submarine_Middle` | 2 |

## Walls — 996 placements, 36 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wall_FenForest_Gate` | 96 |
| 2 | `Land_Wall_Gate_FenR_Big` | 86 |
| 3 | `Land_Wall_Gate_FenG` | 70 |
| 4 | `Land_Wall_Gate_FenR` | 69 |
| 5 | `Land_Wall_Gate_FenG_Big` | 53 |
| 6 | `Land_Wall_Gate_Wood2` | 52 |
| 7 | `Land_Wall_Gate_Tin6_2` | 51 |
| 8 | `Land_Wall_Gate_Village` | 51 |
| 9 | `Land_Wall_Gate_Fen4` | 49 |
| 10 | `Land_Wall_Gate_Village_Red` | 43 |
| 11 | `Land_Wall_Gate_Wood3` | 43 |
| 12 | `Land_Wall_Gate_Ind2A_L` | 34 |
| 13 | `Land_Wall_Gate_Wood1` | 33 |
| 14 | `Land_Wall_Gate_Village_Green` | 29 |
| 15 | `Land_Wall_Gate_Tin6_1` | 28 |
| 16 | `Land_Wall_Gate_Ind2A_R` | 25 |
| 17 | `Land_Wall_Gate_FenR_Open` | 20 |
| 18 | `Land_Wall_Gate_Ind2B_L` | 19 |
| 19 | `Land_Wall_Gate_Ind2B_R` | 19 |
| 20 | `Land_Wall_Gate_FenG_Big_Open` | 17 |
| 21 | `Land_Wall_Gate_Ind1_R` | 16 |
| 22 | `Land_Wall_Gate_Ind1_L` | 14 |
| 23 | `Land_Wall_Gate_FenG_Big_L` | 13 |
| 24 | `Land_Wall_BackAlley_01_l_gate_F` | 10 |
| 25 | `Land_Wall_Gate_FenG_Big_R` | 8 |
| 26 | `Land_Wall_Gate_FenG_Open` | 8 |
| 27 | `Land_Wall_Gate_FenR_Big_Open` | 7 |
| 28 | `Land_Wall_Gate_Fen2_L` | 5 |
| 29 | `Land_Wall_Gate_Fen2_R` | 5 |
| 30 | `Land_Wall_Gate_Fen3` | 5 |
| 31 | `Land_Wall_Gate_FenR_Big_L` | 5 |
| 32 | `Land_Wall_Gate_FenR_Big_R` | 3 |
| 33 | `Land_Wall_Gate_Ind2Rail_L` | 3 |
| 34 | `Land_Wall_Gate_Ind2Rail_R` | 3 |
| 35 | `Land_Wall_Gate_Wood4` | 3 |
| 36 | `Land_Wall_Gate_IndCnc4` | 1 |

## Signs — 39 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Bilboard_notacola` | 8 |
| 2 | `Land_Bilboard_likery_bardak` | 7 |
| 3 | `Land_Bilboard_vodka` | 7 |
| 4 | `Land_Bilboard_Beach` | 6 |
| 5 | `Land_Bilboard_Bienvenudo` | 6 |
| 6 | `Land_Bilboard_strana_noveho_radu` | 5 |

## Ruins — 292 placements, 11 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Ruin_Slum_House4` | 80 |
| 2 | `Land_Ruin_Slum_House3` | 69 |
| 3 | `Land_Ruin_Slum_House2` | 42 |
| 4 | `Land_Ruin_House_1W05` | 35 |
| 5 | `Land_Ruin_Camp_House` | 25 |
| 6 | `Land_Ruin_House_1W02` | 12 |
| 7 | `Land_Ruin_House_1W03` | 11 |
| 8 | `Land_Ruin_Chimney` | 7 |
| 9 | `Land_Ruin_Shed_Closed2` | 5 |
| 10 | `Land_Ruin_House_1W06` | 4 |
| 11 | `Land_Ruin_House_1W01` | 2 |

## Specific — 48 placements, 8 classnames

### Churches and chapels — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Church2_1` | 1 |

### Fuel stations — 28 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 28 |

### Radio and TV facilities — 4 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tower_TC3_Grey` | 2 |
| 2 | `Land_Radio_PanelBig` | 1 |
| 3 | `Land_Tower_TC3_Red` | 1 |

### Amusement parks — 13 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 10 |
| 2 | `Land_Lunapark_Carousel_Small` | 3 |

### Research facilities — 2 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_MobileLaboratory_Ruin` | 2 |

## Uncategorized — 50 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `EffectArea` | 50 |
