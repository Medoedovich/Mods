# ChernarusPlus: map classes without CE placements

**6,782 Building/House objects · 155 exact classnames · 11 categories · 27 groups.**

Counts come from an independent scan of the loaded terrain, verified by two matching grid passes. Building/House is a broad engine family which includes buildings, lamps, gates and stream segments. Unnamed models are counted separately and excluded from this ranking. See the [map scan and CE comparison (Russian)](REPORT.ru.md) for scope and limitations.

This list includes only classes found on the map with **zero entries in the captured `mapgrouppos.xml`** (`MapCount > 0`, `CECount = 0`). It is a list to review for possible loot-layout work, not a finding that loot is missing by mistake. Classes with only some unmatched placements are excluded from this class-level list.

This filter does not check whether a prototype already exists in `mapgroupproto.xml`, whether the model has a suitable loot surface, or whether the object is intended to hold loot. All groups remain visible, including gates, lamps and stream segments. Before creating a layout, inspect the model and the existing prototype definitions. [Full per-class comparison](ce-comparison.csv) · [Map positions without a matching CE placement](map-without-ce.csv).

Groups follow the same hierarchy and order as Proxy Placement Tool: category → subcategory → family → exact classname. Group labels use the editor's English translations and are determined from model paths. Classnames are sorted by descending count within each final group. Colour and damage variants remain separate.

Downloads: [grouped CSV](classes-without-ce.en.csv), [group totals](groups-without-ce.en.csv), [category totals](categories-without-ce.en.csv), [overall map/CE ranking](buildings.csv), [validation metadata](grouping-source.no-ce.en.json).

Validation: all 155 classnames appear in exactly one final group; the total remains 6,782. The grouping rules pass 43 existing editor reference checks. Model sources and checksums are recorded in the [catalog snapshot](../../inputs/chernarusplus-catalog-groups.json).

[Russian version](REPORT-NO-CE.ru.md).

## Category totals

| Category | Classnames | Building/House objects | Groups |
|---|---:|---:|---:|
| Residential | 5 | 1282 | 2 |
| Industrial | 20 | 952 | 7 |
| Military | 8 | 238 | 1 |
| Wrecks | 6 | 294 | 3 |
| Roads | 2 | 2 | 1 |
| Walls | 27 | 1607 | 1 |
| Signs | 25 | 160 | 1 |
| Ruins | 1 | 30 | 1 |
| Specific | 36 | 526 | 8 |
| Water | 24 | 1682 | 1 |
| Uncategorized | 1 | 9 | 1 |

## Residential — 1282 placements, 5 classnames

### Office — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Office_Municipal1` | 1 |

### Misc — 1281 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 505 |
| 2 | `Land_Lamp_City1_amp` | 352 |
| 3 | `Land_Misc_DogHouse` | 303 |
| 4 | `Land_Misc_Toilet_Mobile` | 121 |

## Industrial — 952 placements, 20 classnames

### Farm buildings — 93 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Farm_Hopper` | 61 |
| 2 | `Land_Farm_WaterTower_Small` | 24 |
| 3 | `Land_Farm_Watertower` | 8 |

### Cement works — 16 placements, 3 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Cementworks_Conveyorhall` | 6 |
| 2 | `Land_CementWorks_SiloBig1B` | 6 |
| 3 | `Land_CementWorks_MillA` | 4 |

### Power facilities — 570 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Power_Pole_Wood1_Lamp_Amp` | 235 |
| 2 | `Land_Power_Pole_Conc1_Amp` | 137 |
| 3 | `Land_Power_Pole_Wood1_Amp` | 126 |
| 4 | `Land_Power_Pole_Conc4_Lamp_Amp` | 72 |

### Storage tanks — 119 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 71 |
| 2 | `Land_Tank_Big` | 48 |

### Pipes — 86 placements, 6 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerR` | 24 |
| 2 | `Land_Pipe_Big_CornerL` | 22 |
| 3 | `Land_Pipe_Big_Ground1` | 22 |
| 4 | `Land_Pipe_Big_Ground2` | 15 |
| 5 | `Land_Pipe_Big_BuildL` | 2 |
| 6 | `Land_Pipe_Big_BuildR` | 1 |

### Smokestacks — 11 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 11 |

### Miscellaneous — 57 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 57 |

## Military — 238 placements, 8 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 155 |
| 2 | `Land_Mil_CamoNet_Roof_east` | 72 |
| 3 | `Land_Roadblock_WoodenCrate` | 4 |
| 4 | `Land_Mil_ReinforcedTank1` | 2 |
| 5 | `Land_Mil_ReinforcedTank2` | 2 |
| 6 | `Land_Mil_Radar_Mobile1` | 1 |
| 7 | `Land_Mil_Radar_Mobile2` | 1 |
| 8 | `Land_Tisy_RadarB_Antenna` | 1 |

## Wrecks — 294 placements, 6 classnames

### Ground vehicles — 293 placements, 5 classnames

#### Offroad — 154 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 154 |

#### Other ground vehicles — 139 placements, 4 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 49 |
| 2 | `Land_Wreck_Trailer_Closed` | 48 |
| 3 | `Land_Wreck_Harverster` | 31 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 11 |

### Aircraft — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_2` | 1 |

## Roads — 2 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Tunnel_Biathlon_Left` | 1 |
| 2 | `Land_Tunnel_Biathlon_Right` | 1 |

## Walls — 1607 placements, 27 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Wall_Gate_FenG` | 143 |
| 2 | `Land_Wall_Gate_FenR_Big` | 111 |
| 3 | `Land_Wall_Gate_Wood3` | 111 |
| 4 | `Land_Wall_Gate_Wood1` | 110 |
| 5 | `Land_Wall_Gate_FenR` | 108 |
| 6 | `Land_Wall_Gate_Wood2` | 103 |
| 7 | `Land_Wall_Gate_FenR_Open` | 96 |
| 8 | `Land_Wall_Gate_FenG_Open` | 95 |
| 9 | `Land_Wall_Gate_FenR_Big_Open` | 95 |
| 10 | `Land_Wall_Gate_Ind1_R` | 84 |
| 11 | `Land_Wall_Gate_FenG_Big_Open` | 81 |
| 12 | `Land_Wall_Gate_Ind1_L` | 79 |
| 13 | `Land_Wall_Gate_FenG_Big` | 72 |
| 14 | `Land_Wall_Gate_Village` | 55 |
| 15 | `Land_Wall_Gate_Ind2A_R` | 41 |
| 16 | `Land_Wall_Gate_Fen2_L` | 40 |
| 17 | `Land_Wall_Gate_Fen2_R` | 39 |
| 18 | `Land_Wall_Gate_Ind2A_L` | 38 |
| 19 | `Land_Wall_Gate_Ind2B_L` | 33 |
| 20 | `Land_Wall_Gate_Ind2B_R` | 30 |
| 21 | `Land_Wall_Gate_Wood4` | 12 |
| 22 | `Land_Wall_Gate_Ind2Rail_L` | 8 |
| 23 | `Land_Wall_Gate_Ind2Rail_R` | 8 |
| 24 | `Land_Wall_Gate_Camp` | 6 |
| 25 | `Land_Wall_Gate_FenG_Big_R` | 5 |
| 26 | `Land_Wall_Gate_FenR_Big_L` | 2 |
| 27 | `Land_Wall_Gate_FenR_Big_R` | 2 |

## Signs — 160 placements, 25 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Bilboard_seci_stroje` | 13 |
| 2 | `Land_Bilboard_strana_noveho_radu` | 13 |
| 3 | `Land_Bilboard_vodka` | 11 |
| 4 | `Land_Bilboard_toaletak_armasan` | 10 |
| 5 | `Land_Bilboard_Beach` | 9 |
| 6 | `Land_Bilboard_likery_bardak` | 9 |
| 7 | `Land_Bilboard_zlute_zgrynda` | 9 |
| 8 | `Land_Bilboard_pizza_presto` | 8 |
| 9 | `Land_Bilboard_Riviera` | 8 |
| 10 | `Land_Bilboard_hlinik` | 7 |
| 11 | `Land_Bilboard_cibulka` | 6 |
| 12 | `Land_Bilboard_Escape` | 6 |
| 13 | `Land_Bilboard_smadny_maskrnik` | 6 |
| 14 | `Land_Bilboard_volte_cernaruske_hnuti` | 6 |
| 15 | `Land_Bilboard_alkohol` | 5 |
| 16 | `Land_Bilboard_cigara_chernomorky` | 5 |
| 17 | `Land_Bilboard_vstup_do_CDF` | 5 |
| 18 | `Land_Bilboard_Bienvenudo` | 4 |
| 19 | `Land_Bilboard_Everon` | 4 |
| 20 | `Land_Bilboard_Nogova` | 4 |
| 21 | `Land_Bilboard_Livonia_1` | 3 |
| 22 | `Land_Bilboard_Livonia_2` | 3 |
| 23 | `Land_Bilboard_hey_buddy` | 2 |
| 24 | `Land_Bilboard_notacola` | 2 |
| 25 | `Land_Bilboard_Skiresort` | 2 |

## Ruins — 30 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Ruin_Chimney` | 30 |

## Specific — 526 placements, 36 classnames

### Castles and palaces — 256 placements, 16 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Castle_Wall1_20_nolc` | 43 |
| 2 | `Land_Castle_Wall1_End1_nolc` | 32 |
| 3 | `Land_Castle_WallS_5_D_nolc` | 32 |
| 4 | `Land_Castle_Wall1_End2_nolc` | 27 |
| 5 | `Land_Castle_WallS_End_nolc` | 22 |
| 6 | `Land_Castle_Bastion_nolc` | 20 |
| 7 | `Land_Castle_WallS_10_nolc` | 19 |
| 8 | `Land_Castle_Wall2_30_nolc` | 10 |
| 9 | `Land_Castle_Wall2_End1_nolc` | 10 |
| 10 | `Land_Castle_Wall1_Corner2_nolc` | 9 |
| 11 | `Land_Castle_Donjon` | 8 |
| 12 | `Land_Castle_Wall2_End2_nolc` | 7 |
| 13 | `Land_Castle_Wall2_Corner1_nolc` | 6 |
| 14 | `Land_Castle_Wall1_20_Turn_nolc` | 4 |
| 15 | `Land_Castle_Wall2_Corner2_nolc` | 4 |
| 16 | `Land_Castle_Wall1_Corner1_nolc` | 3 |

### Churches and chapels — 4 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Church2_1` | 4 |

### Monuments and statues — 3 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 2 |
| 2 | `Land_Monument_mig21` | 1 |

### Cableways and ski lifts — 102 placements, 5 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Cableway_Cart` | 27 |
| 2 | `Land_Cableway_Cart2` | 27 |
| 3 | `Land_Cableway_Cart3` | 27 |
| 4 | `Land_Cableway_Tower` | 19 |
| 5 | `Land_Cableway_Base` | 2 |

### Fuel stations — 97 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 97 |

### Prisons — 1 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Prison_Wall_Large` | 1 |

### Radio and TV facilities — 45 placements, 8 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 37 |
| 2 | `Land_Tower_TC3_Red` | 2 |
| 3 | `Land_Radio_PanelBig` | 1 |
| 4 | `Land_Tower_TC2_Mid` | 1 |
| 5 | `Land_Tower_TC2_Top` | 1 |
| 6 | `Land_Tower_TC4_Base` | 1 |
| 7 | `Land_Tower_TC4_Mid` | 1 |
| 8 | `Land_Tower_TC4_Top` | 1 |

### Amusement parks — 18 placements, 2 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 11 |
| 2 | `Land_Lunapark_Carousel_Small` | 7 |

## Water — 1682 placements, 24 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `Land_streambed_leaf_long_straight` | 218 |
| 2 | `Land_streambed_sand_long_straight` | 188 |
| 3 | `Land_streambed_leaf_long_curve_left` | 150 |
| 4 | `Land_streambed_leaf_long_curve_right` | 149 |
| 5 | `Land_streambed_moss_long_straight` | 148 |
| 6 | `Land_streambed_leaf_short_slanted_inv` | 89 |
| 7 | `Land_streambed_sand_short_slanted` | 85 |
| 8 | `Land_streambed_leaf_short_slanted` | 78 |
| 9 | `Land_streambed_moss_long_curve_left` | 68 |
| 10 | `Land_streambed_sand_short_slanted_inv` | 64 |
| 11 | `Land_streambed_leaf_short_straight` | 63 |
| 12 | `Land_streambed_moss_long_curve_right` | 61 |
| 13 | `Land_streambed_sand_short_straight` | 59 |
| 14 | `Land_streambed_moss_short_slanted` | 50 |
| 15 | `Land_streambed_moss_short_slanted_inv` | 47 |
| 16 | `Land_streambed_sand_long_curve_left` | 45 |
| 17 | `Land_streambed_sand_long_curve_right` | 41 |
| 18 | `Land_streambed_moss_short_straight` | 36 |
| 19 | `Land_streambed_sand_long_snake` | 17 |
| 20 | `Land_streambed_leaf_long_snake` | 7 |
| 21 | `Land_streambed_sand_short_arrow` | 6 |
| 22 | `Land_streambed_moss_long_snake` | 5 |
| 23 | `Land_streambed_leaf_short_arrow` | 4 |
| 24 | `Land_streambed_moss_short_arrow` | 4 |

## Uncategorized — 9 placements, 1 classnames

| Rank in group | Exact classname | Building/House objects |
|---:|---|---:|
| 1 | `ContaminatedArea_Static` | 9 |
