# Nasdara: классы карты без размещений CE

**8950 объектов building/house · 197 точных classnames · 11 категорий · 35 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

В этом списке только классы, найденные на карте и имеющие **ноль записей в захваченном `mapgrouppos.xml`**: `MapCount > 0`, `CECount = 0`. Это список для оценки возможных новых раскладок, а не утверждение об ошибке разработчиков. Классы, у которых отсутствует лишь часть размещений CE, в этот список не входят.

Наличие описания класса в `mapgroupproto.xml` и пригодность модели для лута этим фильтром не проверяются. Все группы сохранены, включая фонари, ворота и ручьи. Перед подготовкой раскладки осмотрите модель и проверьте существующий прототип. [Полное сравнение по классам](ce-comparison.csv) · [Координаты объектов без соответствующей позиции CE](map-without-ce.csv).

Файлы: [CSV по группам](classes-without-ce.csv), [итоги конечных групп](groups-without-ce.csv), [итоги категорий](categories-without-ce.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.no-ce.json).

[English version](REPORT-NO-CE.en.md).

Проверка: все 197 classnames распределены по одному разу, сумма количества до и после группировки — 8950. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/nasdara-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 10 | 757 | 3 |
| Промышленные объекты | 65 | 2118 | 14 |
| Военные объекты | 11 | 67 | 1 |
| Остовы | 25 | 634 | 5 |
| Дороги и мосты | 18 | 33 | 1 |
| Стены и ограждения | 37 | 2094 | 1 |
| Руины | 6 | 116 | 1 |
| Специальные объекты | 15 | 92 | 6 |
| Декорации | 1 | 12 | 1 |
| Камни | 6 | 2983 | 1 |
| Без категории | 3 | 44 | 1 |

## Жилые здания — 757 записей, 10 classnames

### Разное — 567 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Mobile` | 332 |
| 2 | `Land_Misc_Table_Market_Spawn` | 89 |
| 3 | `Land_Misc_FireBarrel_Green` | 51 |
| 4 | `Land_Misc_FireBarrel_Red` | 35 |
| 5 | `Land_Misc_FireBarrel_Blue` | 28 |
| 6 | `Land_Misc_FireBarrel_Yellow` | 27 |
| 7 | `Land_Misc_DogHouse` | 5 |

### Дома — 122 записей, 1 classnames

#### Дом 1S — 122 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1S2` | 122 |

### Магазины — 68 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Market1` | 39 |
| 2 | `Land_Market2` | 29 |

## Промышленные объекты — 2118 записей, 65 classnames

### Фермерские постройки — 32 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_WaterTower_Small` | 28 |
| 2 | `Land_Farm_Hopper` | 4 |

### Цементный завод — 2 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_MillA` | 1 |
| 2 | `Land_CementWorks_SiloBig1B` | 1 |

### Гаражи — 9 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 9 |

### Шахты — 12 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mine_Building_Yellow` | 12 |

### Нефтяные объекты — 241 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Desert_DieselPowerPlant_Tank_Big` | 82 |
| 2 | `Land_Oil_Pump` | 70 |
| 3 | `Land_Desert_DieselPowerPlant_Tank_Small` | 68 |
| 4 | `Land_Desert_Smokestack_Metal` | 9 |
| 5 | `Land_DistillationTower_Thick_High` | 7 |
| 6 | `Land_DistillationTower_Thin_Low` | 5 |

### Энергетика — 10 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_WindPowerPlant_Grey` | 6 |
| 2 | `Land_SolarPowerPlant_Tower_Old` | 4 |

### Порты и причалы — 17 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_MooringBuoyNasdara` | 13 |
| 2 | `Land_Pier_Concrete5_Ladder` | 4 |

### Дамбы и плотины — 13 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_KirovDam_Penstock_Connector` | 6 |
| 2 | `Land_KirovDam_Statue_Walkway_A` | 2 |
| 3 | `Land_KirovDam_Overflow_Top` | 1 |
| 4 | `Land_KirovDam_PowerPlant_Base_A` | 1 |
| 5 | `Land_KirovDam_Statue_A` | 1 |
| 6 | `Land_KirovDam_Statue_Staircase` | 1 |
| 7 | `Land_KirovDam_Statue_Walkway_B` | 1 |

### Ирригация — 1466 записей, 20 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

### Водонапорные башни — 30 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

### Резервуары — 137 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 77 |
| 2 | `Land_Tank_Big` | 47 |
| 3 | `Land_Tank_Big3` | 8 |
| 4 | `Land_Tank_Big2` | 5 |

### Трубопроводы — 136 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Desert_Pipe_Big_CornerL` | 31 |
| 2 | `Land_Desert_Pipe_Big_Ground2` | 26 |
| 3 | `Land_Desert_Pipe_Big_Ground1` | 25 |
| 4 | `Land_Desert_Pipe_Big_CornerR` | 22 |
| 5 | `Land_Desert_Pipe_Big_18m_Ladder` | 19 |
| 6 | `Land_Desert_Pipe_Big_BuildL` | 9 |
| 7 | `Land_Desert_Pipe_Big_BuildR` | 4 |

### Дымовые трубы — 9 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 9 |

### Разное — 4 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 4 |

## Военные объекты — 67 записей, 11 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Остовы — 634 записей, 25 classnames

### Наземная техника — 620 записей, 19 classnames

#### Грузовики — 290 записей, 7 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Truck02_White` | 106 |
| 2 | `Land_Wreck_Truck02_Yellow` | 98 |
| 3 | `Land_Wreck_URAL_Chassis_TK` | 65 |
| 4 | `Land_Wreck_ArmedURAL_TK` | 10 |
| 5 | `Land_Wreck_V3S` | 5 |
| 6 | `Land_Wreck_Truck02_Green` | 4 |
| 7 | `Land_Wreck_Truck02_Blue` | 2 |

#### Внедорожники — 12 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_LR_TK` | 7 |
| 2 | `Land_Wreck_LR_Armed_TK` | 5 |

#### Прочая наземная техника — 318 записей, 10 classnames

| Место в группе | Точный classname | Объектов Building/House |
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

### Авиация — 8 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_Body` | 5 |
| 2 | `Land_Static_An2_TK` | 2 |
| 3 | `Land_Wreck_C130J_2` | 1 |

### Суда и лодки — 6 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small8_Red` | 3 |
| 2 | `Land_Boat_Small8_Blue` | 2 |
| 3 | `Land_Boat_Small10_Red` | 1 |

## Дороги и мосты — 33 записей, 18 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Стены и ограждения — 2094 записей, 37 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Руины — 116 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Ruin_Slum_House4` | 37 |
| 2 | `Land_Ruin_Slum_House2` | 26 |
| 3 | `Land_Ruin_Slum_House3` | 20 |
| 4 | `Land_Ruin_Chimney` | 16 |
| 5 | `Land_Ruin_Shed_Closed2` | 14 |
| 6 | `Land_Ruin_Camp_House` | 3 |

## Специальные объекты — 92 записей, 15 classnames

### Замки и дворцы — 9 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

### Мечети и минареты — 5 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Minaret2` | 5 |

### Кладбища и кресты — 5 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mausoleum_Small2_Dam` | 5 |

### Памятники и статуи — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 1 |

### Автозаправки — 69 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Takistan` | 69 |

### Радио- и телецентры — 3 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tower_TC3_Red` | 2 |
| 2 | `Land_Tower_TC3_Grey` | 1 |

## Декорации — 12 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_WaterWell_Brick` | 12 |

## Камни — 2983 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_ErodedEmbankment_01_dirt_straight` | 1180 |
| 2 | `Land_ErodedEmbankment_01_dirt_wave` | 796 |
| 3 | `Land_ErodedEmbankment_01_grass_straight` | 550 |
| 4 | `Land_ErodedEmbankment_01_grass_wave` | 241 |
| 5 | `Land_ErodedEmbankment_01_dirt_turn` | 181 |
| 6 | `Land_ErodedEmbankment_01_grass_turn` | 35 |

## Без категории — 44 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `BunkerBroadcastProxy` | 23 |
| 2 | `EffectArea` | 15 |
| 3 | `ContaminatedArea_Static` | 6 |
