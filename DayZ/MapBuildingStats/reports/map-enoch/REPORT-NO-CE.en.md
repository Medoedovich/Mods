# Livonia: map classes without CE placements

**2,773 Building/House objects · 93 exact classnames · 9 categories · 22 groups.**

Counts come from an independent scan of the loaded terrain, verified by two matching grid passes. Building/House is a broad engine family which includes buildings, lamps, gates and stream segments. Unnamed models are counted separately and excluded from this ranking. See the [map scan and CE comparison (Russian)](REPORT.ru.md) for scope and limitations.

Named script-created helpers are excluded under the published [scan policy](../../catalog/scan-exclusions.json). Every retained instance matches between the two grids; raw counts, raw hashes and [excluded instances](scan-exclusions.csv) remain available in the parent audit. This is not a claim that the unfiltered raw scans are identical.

This list includes only classes found on the map with **zero entries in the captured `mapgrouppos.xml`** (`MapCount > 0`, `CECount = 0`). It is a list to review for possible loot-layout work, not a finding that loot is missing by mistake. Classes with only some unmatched placements are excluded from this class-level list.

This filter does not check whether a prototype already exists in `mapgroupproto.xml`, whether the model has a suitable loot surface, or whether the object is intended to hold loot. All groups remain visible, including gates, lamps and stream segments. Before creating a layout, inspect the model and the existing prototype definitions. [Full per-class comparison](ce-comparison.csv) · [Map positions without a matching CE placement](map-without-ce.csv).

Groups follow the same hierarchy and order as Proxy Placement Tool: category → subcategory → family → exact classname. Group labels use the editor's English translations and are determined from model paths. Classnames are sorted by descending count within each final group. Colour and damage variants remain separate.

Downloads: [grouped CSV](classes-without-ce.en.csv), [group totals](groups-without-ce.en.csv), [category totals](categories-without-ce.en.csv), [overall map/CE ranking](buildings.csv), [validation metadata](grouping-source.no-ce.en.json).

Validation: all 93 classnames appear in exactly one final group; the total remains 2,773. The grouping rules pass 43 existing editor reference checks. Model sources and checksums are recorded in the [catalog snapshot](../../inputs/enoch-catalog-groups.json).

[Russian version](REPORT-NO-CE.ru.md).

## Category totals

| Category | Classnames | Building/House objects | Groups |
|---|---:|---:|---:|
| Residential | 4 | 873 | 1 |
| Industrial | 12 | 321 | 7 |
| Military | 4 | 71 | 1 |
| Underground | 18 | 95 | 1 |
| Wrecks | 7 | 311 | 4 |
| Walls | 22 | 783 | 1 |
| Ruins | 14 | 123 | 1 |
| Specific | 11 | 188 | 5 |
| Uncategorized | 1 | 8 | 1 |

## Residential — 873 placements, 4 classnames

### Misc — 873 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 507 |
| 2 | `Land_Lamp_City1_amp` | 335 |
| 3 | `Land_Misc_Toilet_Mobile` | 21 |
| 4 | `Land_Misc_DogHouse` | 10 |

## Industrial — 321 placements, 12 classnames

### Farm buildings — 7 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Farm_Watertower` | 7 |

### Cement works — 2 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_CementWorks_SiloBig1B` | 2 |

### Garages — 4 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 4 |

### Power facilities — 76 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Power_VHV_Tower` | 69 |
| 2 | `Land_Power_VHV_Tower_Corner` | 6 |
| 3 | `Land_WindPowerPlant_Grey` | 1 |

### Pipes — 29 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerR` | 10 |
| 2 | `Land_Pipe_Big_CornerL` | 7 |
| 3 | `Land_Pipe_Big_Ground1` | 7 |
| 4 | `Land_Pipe_Big_Ground2` | 5 |

### Smokestacks — 6 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |

### Miscellaneous — 197 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 197 |

## Military — 71 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 46 |
| 2 | `Land_Mil_CamoNet_Roof_east` | 21 |
| 3 | `Land_Mil_Radar_Mobile1` | 3 |
| 4 | `Land_Tisy_RadarB_Antenna` | 1 |

## Underground — 95 placements, 18 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Underground_Stairs_Block` | 32 |
| 2 | `Land_Underground_Stairs_Collapsed` | 10 |
| 3 | `Land_Underground_Tunnel_Single` | 10 |
| 4 | `Land_Underground_Corridor_Connector` | 7 |
| 5 | `Land_Underground_Stairs_Start` | 6 |
| 6 | `Land_Underground_Stairs_Block_Terminator` | 5 |
| 7 | `Land_Underground_Stairs_Block_Corridor_NoDoor` | 4 |
| 8 | `Land_Underground_Corridor_Main_Both` | 3 |
| 9 | `Land_Underground_Stairs_Block_Corridor` | 3 |
| 10 | `Land_Underground_Tunnel_Single_Right` | 3 |
| 11 | `Land_Underground_Corridor_Main_Left` | 2 |
| 12 | `Land_Underground_Corridor_Main_Right` | 2 |
| 13 | `Land_Underground_Panel` | 2 |
| 14 | `Land_Underground_Panel_Lever` | 2 |
| 15 | `Land_Underground_Corridor_Connector_Inv` | 1 |
| 16 | `Land_Underground_Stairs_Exit` | 1 |
| 17 | `Land_Underground_Storage_Big` | 1 |
| 18 | `Land_Underground_WaterReservoir` | 1 |

## Wrecks — 311 placements, 7 classnames

### Ground vehicles — 307 placements, 6 classnames

#### Truck — 43 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_V3S` | 43 |

#### Offroad — 71 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 71 |

#### Other ground vehicles — 193 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 81 |
| 2 | `Land_Wreck_Harverster` | 53 |
| 3 | `Land_Wreck_Trailer_Closed` | 46 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 13 |

### Ships and boats — 4 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Boat_Small4` | 4 |

## Walls — 783 placements, 22 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wall_Gate_Ind1_R` | 160 |
| 2 | `Land_Wall_Gate_Ind1_L` | 127 |
| 3 | `Land_Wall_Gate_FenG_Big_R` | 69 |
| 4 | `Land_Wall_Gate_Ind2A_R` | 67 |
| 5 | `Land_Wall_FenForest_Gate` | 62 |
| 6 | `Land_Wall_Gate_Ind2A_L` | 62 |
| 7 | `Land_Wall_Gate_FenG_Big` | 56 |
| 8 | `Land_Wall_Gate_Tin6_2` | 39 |
| 9 | `Land_Wall_Gate_Fen4` | 32 |
| 10 | `Land_Wall_Gate_Wood3` | 27 |
| 11 | `Land_Wall_Gate_Fen3` | 21 |
| 12 | `Land_Wall_Gate_Wood2` | 18 |
| 13 | `Land_Wall_Gate_FenG_Big_Open` | 9 |
| 14 | `Land_Wall_Gate_Tin6_1` | 8 |
| 15 | `Land_Wall_Gate_FenR_Big` | 5 |
| 16 | `Land_Wall_Gate_Ind2Rail_L` | 4 |
| 17 | `Land_Wall_Gate_IndCnc4_Low` | 4 |
| 18 | `Land_Wall_Gate_FenG_Big_L` | 3 |
| 19 | `Land_Wall_Gate_Ind2Rail_R` | 3 |
| 20 | `Land_Wall_Gate_Village` | 3 |
| 21 | `Land_Wall_Gate_FenG` | 2 |
| 22 | `Land_Wall_Gate_IndCnc4` | 2 |

## Ruins — 123 placements, 14 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Ruin_Chimney` | 51 |
| 2 | `Land_Ruin_HouseSmall1_Half` | 42 |
| 3 | `Land_Ruin_House_2B01` | 11 |
| 4 | `Land_Ruin_Chapel2_White` | 4 |
| 5 | `Land_Ruin_Chapel2_Yellow` | 3 |
| 6 | `Land_Ruin_Slum_House3` | 3 |
| 7 | `Land_Ruin_Slum_House4` | 2 |
| 8 | `Land_Ruin_Highway_Pillar1_Garage` | 1 |
| 9 | `Land_Ruin_House_1W04` | 1 |
| 10 | `Land_Ruin_House_1W08` | 1 |
| 11 | `Land_Ruin_House_2B02` | 1 |
| 12 | `Land_Ruin_Shed_Closed2` | 1 |
| 13 | `Land_Ruin_Slum_House2` | 1 |
| 14 | `Land_Ruin_Smokestack_Metal` | 1 |

## Specific — 188 placements, 11 classnames

### Castles and palaces — 12 placements, 5 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Castle_Wall2_End1_nolc` | 4 |
| 2 | `Land_Castle_Wall2_End2_nolc` | 3 |
| 3 | `Land_Castle_Bastion_nolc` | 2 |
| 4 | `Land_Castle_Wall1_Corner1_nolc` | 2 |
| 5 | `Land_Castle_Wall1_Corner2_nolc` | 1 |

### Cemeteries and crosses — 84 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Calvary1` | 84 |

### Fuel stations — 34 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Enoch` | 26 |
| 2 | `Land_FuelStation_Feed` | 8 |

### Radio and TV facilities — 16 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 16 |

### Amusement parks — 42 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 28 |
| 2 | `Land_Lunapark_Carousel_Small` | 14 |

## Uncategorized — 8 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `ContaminatedArea_Static` | 8 |
