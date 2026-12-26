# Nasdara: объекты карты по группам редактора

**22887 объектов building/house · 509 точных classnames · 11 категорий · 66 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.json).

Проверка: все 509 classnames распределены по одному разу, сумма количества до и после группировки — 22887. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/nasdara-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 90 | 9470 | 18 |
| Промышленные объекты | 125 | 3652 | 22 |
| Военные объекты | 75 | 852 | 1 |
| Остовы | 70 | 3003 | 7 |
| Дороги и мосты | 21 | 43 | 1 |
| Стены и ограждения | 37 | 2094 | 1 |
| Руины | 6 | 116 | 1 |
| Специальные объекты | 75 | 618 | 12 |
| Декорации | 1 | 12 | 1 |
| Камни | 6 | 2983 | 1 |
| Без категории | 3 | 44 | 1 |

## Жилые здания — 9470 записей, 90 classnames

### Сараи — 1873 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_W1` | 519 |
| 2 | `Land_Shed_W3` | 347 |
| 3 | `Land_Shed_M3` | 222 |
| 4 | `Land_Shed_W2` | 219 |
| 5 | `Land_Shed_M1` | 215 |
| 6 | `Land_Shed_W6` | 176 |
| 7 | `Land_Shed_W4` | 94 |
| 8 | `Land_Shed_M4` | 41 |
| 9 | `Land_Shed_W5` | 40 |

### Офисы — 7 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Office2` | 4 |
| 2 | `Land_Office1` | 3 |

### Разное — 584 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Mobile` | 332 |
| 2 | `Land_Misc_Table_Market_Spawn` | 89 |
| 3 | `Land_Misc_FireBarrel_Green` | 51 |
| 4 | `Land_Misc_FireBarrel_Red` | 35 |
| 5 | `Land_Misc_FireBarrel_Blue` | 28 |
| 6 | `Land_Misc_FireBarrel_Yellow` | 27 |
| 7 | `Land_Misc_Table_Large_Spawn` | 9 |
| 8 | `Land_Misc_Toilet_Dry` | 8 |
| 9 | `Land_Misc_DogHouse` | 5 |

### Дома — 5372 записей, 36 classnames

#### Дом 1C — 34 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1C1` | 33 |
| 2 | `Land_House_1C1_Dam1` | 1 |

#### Дом 2C — 244 записей, 8 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2C4` | 63 |
| 2 | `Land_House_2C2` | 58 |
| 3 | `Land_House_2C3_3` | 48 |
| 4 | `Land_House_2C1` | 37 |
| 5 | `Land_House_2C3_1` | 32 |
| 6 | `Land_House_2C3_2` | 4 |
| 7 | `Land_House_2C2_Dam3` | 1 |
| 8 | `Land_House_2C4_Dam2` | 1 |

#### Дом 3C — 30 записей, 3 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_3C1` | 25 |
| 2 | `Land_House_3C1_Dam3` | 4 |
| 3 | `Land_House_3C1_Dam2` | 1 |

#### Дом 1M — 3277 записей, 8 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1M1` | 1137 |
| 2 | `Land_House_1M2` | 791 |
| 3 | `Land_House_1M3` | 408 |
| 4 | `Land_House_1M4` | 328 |
| 5 | `Land_House_1M4_Dam2` | 208 |
| 6 | `Land_House_1M2_Dam2` | 193 |
| 7 | `Land_House_1M3_Dam2` | 164 |
| 8 | `Land_House_1M5` | 48 |

#### Дом 2M — 869 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2M2` | 344 |
| 2 | `Land_House_2M1` | 281 |
| 3 | `Land_House_2M2_Dam2` | 161 |
| 4 | `Land_House_2M1_Dam2` | 83 |

#### Дом 1S — 358 записей, 3 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1S1` | 153 |
| 2 | `Land_House_1S2` | 122 |
| 3 | `Land_House_1S2_Dam2` | 83 |

#### Дом 2S — 416 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2S1` | 199 |
| 2 | `Land_House_2S1_Dam3` | 126 |
| 3 | `Land_House_2S2` | 81 |
| 4 | `Land_House_2S2_Dam1` | 10 |

#### Дом 3S — 144 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_3S2_Dam2` | 40 |
| 2 | `Land_House_3S2` | 39 |
| 3 | `Land_House_3S1` | 38 |
| 4 | `Land_House_3S1_Dam3` | 27 |

### Городские здания — 172 записей, 5 classnames

#### HouseBlock 2C — 161 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HouseBlock_2C1` | 85 |
| 2 | `Land_HouseBlock_2C_Corner` | 73 |
| 3 | `Land_HouseBlock_2C1_Dam1` | 2 |
| 4 | `Land_HouseBlock_2C1_Dam2` | 1 |

#### Пожарные части — 11 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_FireStation_Takistan` | 11 |

### Магазины — 224 записей, 13 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Store_CarService` | 58 |
| 2 | `Land_Store_Street2` | 46 |
| 3 | `Land_Market1` | 39 |
| 4 | `Land_Store_Street1` | 37 |
| 5 | `Land_Market2` | 29 |
| 6 | `Land_Store_Street1_Dam3` | 3 |
| 7 | `Land_Store_Street2_Dam1` | 3 |
| 8 | `Land_Store_CarService_Dam1` | 2 |
| 9 | `Land_Store_Street1_Dam2` | 2 |
| 10 | `Land_Store_Street2_Dam2` | 2 |
| 11 | `Land_Store_CarService_Dam2` | 1 |
| 12 | `Land_Store_Street1_Dam1` | 1 |
| 13 | `Land_Store_Street2_Dam3` | 1 |

### Медицинские здания — 55 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HealthCare_Takistan` | 27 |
| 2 | `Land_Medical_Tent_Big` | 20 |
| 3 | `Land_Medical_Tent_Shower` | 7 |
| 4 | `Land_Hospital_Takistan` | 1 |

### Полицейские участки — 19 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_PoliceStation_Small_Takistan` | 17 |
| 2 | `Land_PoliceStation_Large_Takistan` | 2 |

### Автостанции и остановки — 31 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_BusStation_wall_bench` | 18 |
| 2 | `Land_BusStop_City` | 11 |
| 3 | `Land_BusStation_building` | 2 |

### Трущобы — 1133 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Slum_House4` | 314 |
| 2 | `Land_Slum_House3` | 273 |
| 3 | `Land_Slum_House2` | 220 |
| 4 | `Land_Slum_House1` | 103 |
| 5 | `Land_Slum_House6` | 100 |
| 6 | `Land_Slum_House5` | 65 |
| 7 | `Land_Slum_House7` | 58 |

## Промышленные объекты — 3652 записей, 125 classnames

### Контейнеры — 183 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Container_1Aoh` | 108 |
| 2 | `Land_Container_1Bo` | 75 |

### Фермерские постройки — 37 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_WaterTower_Small` | 28 |
| 2 | `Land_Farm_Hopper2` | 5 |
| 3 | `Land_Farm_Hopper` | 4 |

### Цементный завод — 42 записей, 12 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_ExpeditionA` | 8 |
| 2 | `Land_CementWorks_ExpeditionC` | 7 |
| 3 | `Land_CementWorks_ExpeditionB` | 5 |
| 4 | `Land_CementWorks_Hall2_Brick` | 4 |
| 5 | `Land_CementWorks_Hall2_Grey` | 4 |
| 6 | `Land_CementWorks_RotFurnace` | 4 |
| 7 | `Land_CementWorks_MillC` | 3 |
| 8 | `Land_CementWorks_Hall1` | 2 |
| 9 | `Land_CementWorks_MillB` | 2 |
| 10 | `Land_CementWorks_MillA` | 1 |
| 11 | `Land_CementWorks_SiloBig1A` | 1 |
| 12 | `Land_CementWorks_SiloBig1B` | 1 |

### Фабрики — 7 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Factory_Small` | 6 |
| 2 | `Land_Factory_Lathes` | 1 |

### Мастерские и ремонт — 383 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Workshop1` | 111 |
| 2 | `Land_Workshop5` | 70 |
| 3 | `Land_Workshop2` | 69 |
| 4 | `Land_Workshop3` | 61 |
| 5 | `Land_Workshop4` | 51 |
| 6 | `Land_Workshop_FuelStation` | 15 |
| 7 | `Land_Repair_Center` | 6 |

### Гаражи — 159 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 86 |
| 2 | `Land_Garage_Office` | 23 |
| 3 | `Land_Garage_Row_Big` | 22 |
| 4 | `Land_Garage_Medium` | 9 |
| 5 | `Land_Garage_Small` | 8 |
| 6 | `Land_Garage_Tall` | 7 |
| 7 | `Land_Garage_Big` | 4 |

### Промышленные здания — 55 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Guardhouse` | 37 |
| 2 | `Land_Water_Station` | 18 |

### Стройки — 51 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Construction_House1` | 20 |
| 2 | `Land_Construction_House2` | 15 |
| 3 | `Land_Construction_Crane` | 13 |
| 4 | `Land_Construction_Building` | 3 |

### Сараи и навесы — 318 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_Closed_Small1` | 132 |
| 2 | `Land_Shed_Closed_Small2` | 106 |
| 3 | `Land_Shed_Closed` | 48 |
| 4 | `Land_Shed_Closed2` | 32 |

### Лесопилки — 9 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Sawmill_Illuminanttower` | 6 |
| 2 | `Land_Sawmill_Building` | 3 |

### Шахты — 12 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mine_Building_Yellow` | 12 |

### Карьеры — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Quarry_Main` | 2 |

### Нефтяные объекты — 248 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Desert_DieselPowerPlant_Tank_Big` | 82 |
| 2 | `Land_Oil_Pump` | 70 |
| 3 | `Land_Desert_DieselPowerPlant_Tank_Small` | 68 |
| 4 | `Land_Desert_Smokestack_Metal` | 9 |
| 5 | `Land_DistillationTower_Thick_High` | 7 |
| 6 | `Land_Oil_DrillTower` | 7 |
| 7 | `Land_DistillationTower_Thin_Low` | 5 |

### Энергетика — 43 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Power_Station` | 31 |
| 2 | `Land_WindPowerPlant_Grey` | 6 |
| 3 | `Land_SolarPowerPlant_Tower_Old` | 4 |
| 4 | `Land_DieselPowerPlant_Tank_Small` | 2 |

### Порты и причалы — 23 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_MooringBuoyNasdara` | 13 |
| 2 | `Land_Pier_Concrete5_Ladder` | 4 |
| 3 | `Land_Pier_Crane_A` | 3 |
| 4 | `Land_Pier_Crane_B` | 3 |

### Дамбы и плотины — 20 записей, 12 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_KirovDam_Penstock_Connector` | 6 |
| 2 | `Land_KirovDam_House_B` | 3 |
| 3 | `Land_KirovDam_Statue_Walkway_A` | 2 |
| 4 | `Land_KirovDam_House_A` | 1 |
| 5 | `Land_KirovDam_Outlet_A` | 1 |
| 6 | `Land_KirovDam_Outlet_B` | 1 |
| 7 | `Land_KirovDam_Overflow_Top` | 1 |
| 8 | `Land_KirovDam_PowerPlant` | 1 |
| 9 | `Land_KirovDam_PowerPlant_Base_A` | 1 |
| 10 | `Land_KirovDam_Statue_A` | 1 |
| 11 | `Land_KirovDam_Statue_Staircase` | 1 |
| 12 | `Land_KirovDam_Statue_Walkway_B` | 1 |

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

### Водонапорные башни — 58 записей, 12 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_WaterTower_Small_02` | 20 |
| 2 | `Land_WaterTower_Small_01` | 7 |
| 3 | `Land_WaterTower_Medium_02` | 6 |
| 4 | `Land_WaterTower_Medium_03` | 5 |
| 5 | `Land_WaterTower_Large_01` | 4 |
| 6 | `Land_WaterTower_Medium_01` | 4 |
| 7 | `Land_WaterTower_Medium_01_Dam` | 4 |
| 8 | `Land_WaterTower_Small_01_Dam` | 4 |
| 9 | `Land_WaterTower_Large_01_Dam` | 1 |
| 10 | `Land_WaterTower_Large_02` | 1 |
| 11 | `Land_WaterTower_Medium_02_Dam` | 1 |
| 12 | `Land_WaterTower_Medium_03_Dam` | 1 |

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

### Дымовые трубы — 18 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 9 |
| 2 | `Land_Smokestack_Big` | 4 |
| 3 | `Land_Smokestack_Medium` | 4 |
| 4 | `Land_Smokestack_Brick` | 1 |

### Разное — 245 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_WoodenCrate_Spawn` | 119 |
| 2 | `Land_Misc_Pallet_Spawn` | 68 |
| 3 | `Land_Misc_Scaffolding` | 54 |
| 4 | `Land_Misc_Through_Static` | 4 |

## Военные объекты — 852 записей, 75 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Container_1Moh_Desert` | 102 |
| 2 | `Land_Roadblock_Table` | 61 |
| 3 | `Land_Container_1Mo_Desert` | 60 |
| 4 | `Land_Mil_GuardShed` | 50 |
| 5 | `Land_HBarrierTower_TK` | 44 |
| 6 | `Land_Mil_ContainerHabitat_Office` | 38 |
| 7 | `Land_Roadblock_WoodenCrate` | 36 |
| 8 | `Land_Mil_ContainerWatchTower` | 30 |
| 9 | `Land_Mil_Tower_Small` | 30 |
| 10 | `Land_Mil_ContainerHabitat_Armory` | 27 |
| 11 | `Land_Mil_Guardhouse1` | 25 |
| 12 | `Land_Container_1Moh_ION` | 23 |
| 13 | `Land_Mil_ContainerHabitat_Medical` | 19 |
| 14 | `Land_Container_1Mo_ION` | 17 |
| 15 | `Land_Mil_Guardhouse2` | 14 |
| 16 | `Land_Mil_Antena_K7` | 13 |
| 17 | `Land_Mil_Fortified_Nest_Small` | 13 |
| 18 | `Land_Mil_Tent_Big1_1_Desert` | 13 |
| 19 | `Land_Mil_Tent_Big1_2_Desert` | 13 |
| 20 | `Land_Mil_Tent_Big2_1_Desert` | 11 |
| 21 | `Land_Mil_Fortified_Nest_Watchtower_Desert` | 10 |
| 22 | `Land_Bunker_Basement_Storage` | 8 |
| 23 | `Land_Mil_Barracks4` | 8 |
| 24 | `Land_Mil_Tent_Big2_5_Desert` | 8 |
| 25 | `Land_Mil_Tent_Big2_Desert_Dam` | 8 |
| 26 | `Land_RocketBase_Barracks` | 8 |
| 27 | `Land_Mil_Tent_Big2_2_Desert` | 7 |
| 28 | `Land_Mil_Tent_Big2_4_Desert` | 7 |
| 29 | `Land_Mil_Tent_Big5_1_Desert` | 7 |
| 30 | `Land_Mil_Tent_Big5_5_Desert` | 7 |
| 31 | `Land_Mil_Barracks3` | 6 |
| 32 | `Land_Mil_Barracks5_Desert` | 6 |
| 33 | `Land_Mil_Tent_Big1_3_Desert` | 6 |
| 34 | `Land_Mil_Tent_Big1_5_Desert` | 6 |
| 35 | `Land_Mil_Tent_Big2_3_Desert` | 6 |
| 36 | `Land_Mil_Barracks2` | 5 |
| 37 | `Land_Mil_Tent_Big1_4_Desert` | 5 |
| 38 | `Land_Mil_Tent_Big4_Desert` | 5 |
| 39 | `Land_Mil_Tent_Big5_2_Desert` | 5 |
| 40 | `Land_Mil_Tent_Big5_4_Desert` | 5 |
| 41 | `Land_Bunker_Basement_Medical` | 4 |
| 42 | `Land_Bunker_Shelter_Storage` | 4 |
| 43 | `Land_Mil_Barracks1` | 4 |
| 44 | `Land_Mil_GuardTower` | 4 |
| 45 | `Land_Mil_Radar_Mobile1` | 4 |
| 46 | `Land_RocketBase_MissileStorage` | 4 |
| 47 | `Land_Airfield_Hangar_Desert` | 3 |
| 48 | `Land_Bunker_Basement_Civilian` | 3 |
| 49 | `Land_Bunker_Shelter_Medical` | 3 |
| 50 | `Land_Mil_GuardBox_Brown` | 3 |
| 51 | `Land_Mil_GuardHouse3` | 3 |
| 52 | `Land_Mil_Tent_Big5_3_Desert` | 3 |
| 53 | `Land_RocketBase_FuelingStation` | 3 |
| 54 | `Land_RocketBase_Garages` | 3 |
| 55 | `Land_RocketBase_MissileStorage2` | 3 |
| 56 | `Land_Container_1Mo_IONd` | 2 |
| 57 | `Land_Mil_Barracks_Round_Desert` | 2 |
| 58 | `Land_Mil_Barracks6_Old` | 2 |
| 59 | `Land_Mil_Radar_Mobile2` | 2 |
| 60 | `Land_Mil_Radar_Mobile3` | 2 |
| 61 | `Land_Mil_Tent_Big3_Desert` | 2 |
| 62 | `Land_RocketBase_FuelTank_Camo` | 2 |
| 63 | `Land_Tisy_HQ` | 2 |
| 64 | `Land_Tisy_KitchenRoom` | 2 |
| 65 | `Land_Airfield_Radar_Tall` | 1 |
| 66 | `Land_Bunker_Shelter_Office` | 1 |
| 67 | `Land_Container_1Moh_IONd` | 1 |
| 68 | `Land_Mil_Airfield_HQ` | 1 |
| 69 | `Land_Mil_ATC_Small_Desert` | 1 |
| 70 | `Land_Mil_Barracks5` | 1 |
| 71 | `Land_Mil_ControlTower_East` | 1 |
| 72 | `Land_Mil_GuardBox_Smooth` | 1 |
| 73 | `Land_RocketBase_FuelTank` | 1 |
| 74 | `Land_RocketBase_LaunchControl` | 1 |
| 75 | `Land_Tisy_Barracks` | 1 |

## Остовы — 3003 записей, 70 classnames

### Наземная техника — 2986 записей, 63 classnames

#### Грузовики — 703 записей, 13 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_wreck_truck01_aban1_blue` | 203 |
| 2 | `Land_wreck_truck01_aban2_orange` | 164 |
| 3 | `Land_Wreck_Truck02_White` | 106 |
| 4 | `Land_Wreck_Truck02_Yellow` | 98 |
| 5 | `Land_Wreck_URAL_Chassis_TK` | 65 |
| 6 | `Land_wreck_truck01_aban1_orange` | 17 |
| 7 | `Land_wreck_truck01_aban1_green` | 16 |
| 8 | `Land_Wreck_ArmedURAL_TK` | 10 |
| 9 | `Land_wreck_truck01_aban2_blue` | 10 |
| 10 | `Land_Wreck_V3S` | 5 |
| 11 | `Land_Wreck_Truck02_Green` | 4 |
| 12 | `Land_wreck_truck01_aban2_green` | 3 |
| 13 | `Land_Wreck_Truck02_Blue` | 2 |

#### Седаны — 501 записей, 9 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_sed01_aban1_white` | 154 |
| 2 | `Land_Wreck_sed02_aban2_yellow` | 147 |
| 3 | `Land_Wreck_sed02_aban1_grey` | 94 |
| 4 | `Land_Wreck_sed01_aban2_white` | 93 |
| 5 | `Land_Wreck_sed02_aban2_red` | 5 |
| 6 | `Land_Wreck_sed01_aban1_wine` | 4 |
| 7 | `Land_Wreck_sed02_aban1_red` | 2 |
| 8 | `Land_Wreck_sed02_aban1_yellow` | 1 |
| 9 | `Land_Wreck_sed02_aban2_grey` | 1 |

#### Внедорожники — 591 записей, 14 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_hb01_aban2_white` | 151 |
| 2 | `Land_Wreck_hb01_aban1_white` | 136 |
| 3 | `Land_Wreck_UAZ_TK` | 120 |
| 4 | `Land_Wreck_Offroad02_Aban1_TK` | 63 |
| 5 | `Land_Wreck_UAZ_Aban1_Police` | 34 |
| 6 | `Land_Wreck_Offroad02_Aban2_TK` | 23 |
| 7 | `Land_Wreck_Offroad02_Medic_TK` | 20 |
| 8 | `Land_Wreck_hb01_aban2_blue` | 18 |
| 9 | `Land_Wreck_LR_TK` | 7 |
| 10 | `Land_Wreck_hb01_aban1_green` | 6 |
| 11 | `Land_Wreck_LR_Armed_TK` | 5 |
| 12 | `Land_Wreck_hb01_aban1_blue` | 4 |
| 13 | `Land_Wreck_hb01_aban2_green` | 3 |
| 14 | `Land_Wreck_UAZ_Aban2_Police` | 1 |

#### Хэтчбеки — 193 записей, 5 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban2_red` | 77 |
| 2 | `Land_Wreck_hb02_aban1_blue` | 72 |
| 3 | `Land_Wreck_hb02_aban1_red` | 35 |
| 4 | `Land_Wreck_hb02_aban2_blue` | 5 |
| 5 | `Land_Wreck_hb02_aban2_black` | 4 |

#### Прочая наземная техника — 998 записей, 22 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Pickup01_Aban_White` | 234 |
| 2 | `Land_Wreck_Caravan_WGreen` | 135 |
| 3 | `Land_Wreck_Tractor` | 75 |
| 4 | `Land_Wreck_Trailer_Double_Tarp_White` | 71 |
| 5 | `Land_Wreck_Pickup01_Aban_Red` | 66 |
| 6 | `Land_Wreck_Ikarus` | 64 |
| 7 | `Land_Wreck_Pickup01_Armed_TK` | 55 |
| 8 | `Land_Wreck_Trailer_Closed` | 53 |
| 9 | `Land_Wreck_Trailer_Double_Tanker_White` | 48 |
| 10 | `Land_Wreck_Bradley` | 29 |
| 11 | `Land_Wreck_S1023_Medic_TK` | 27 |
| 12 | `Land_Wreck_Trailer_Double_Tanker_Red` | 27 |
| 13 | `Land_Wreck_BTR70_TK` | 23 |
| 14 | `Land_Wreck_Caravan_MRust` | 22 |
| 15 | `Land_Wreck_Caravan_WBrown` | 21 |
| 16 | `Land_Wreck_Trailer_Double_Tarp_Yellow` | 17 |
| 17 | `Land_Wreck_Caravan_MGreen` | 13 |
| 18 | `Land_Wreck_SCUDLauncher_Loaded` | 6 |
| 19 | `Land_Wreck_Trailer_Double_Tarp_Blue` | 6 |
| 20 | `Land_Wreck_Pickup01_Aban_Yellow` | 4 |
| 21 | `Land_Wreck_Trailer_Double_TarpC_White` | 1 |
| 22 | `Land_Wreck_Trailer_Double_TarpC_Yellow` | 1 |

### Авиация — 8 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_Body` | 5 |
| 2 | `Land_Static_An2_TK` | 2 |
| 3 | `Land_Wreck_C130J_2` | 1 |

### Суда и лодки — 9 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small1` | 3 |
| 2 | `Land_Boat_Small8_Red` | 3 |
| 3 | `Land_Boat_Small8_Blue` | 2 |
| 4 | `Land_Boat_Small10_Red` | 1 |

## Дороги и мосты — 43 записей, 21 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tunnel_Medical_Room` | 7 |
| 2 | `Land_Tunnel_Single_Straight_15m` | 6 |
| 3 | `Land_Tunnel_Bend_Left` | 3 |
| 4 | `Land_Tunnel_Emergency_Stop_01` | 3 |
| 5 | `Land_Tunnel_Entrance` | 3 |
| 6 | `Land_Tunnel_Collapsed_Obstacle` | 2 |
| 7 | `Land_Tunnel_Single_Bunker` | 2 |
| 8 | `Land_Tunnel_Single_Collapsed` | 2 |
| 9 | `Land_Tunnel_Single_Emergency_Stop` | 2 |
| 10 | `Land_Tunnel_Straight_50m` | 2 |
| 11 | `Land_Tunnel_Collapsed` | 1 |
| 12 | `Land_Tunnel_Connected_01` | 1 |
| 13 | `Land_Tunnel_Connected_02` | 1 |
| 14 | `Land_Tunnel_Connected_03` | 1 |
| 15 | `Land_Tunnel_Emergency_Stop_02` | 1 |
| 16 | `Land_Tunnel_Emergency_Stop_03` | 1 |
| 17 | `Land_Tunnel_Entrance_Collapsed` | 1 |
| 18 | `Land_Tunnel_Maintenance_Room` | 1 |
| 19 | `Land_Tunnel_Single_2_Collapsed` | 1 |
| 20 | `Land_Tunnel_Straight_10m` | 1 |
| 21 | `Land_Tunnel_Straight_15m` | 1 |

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

## Специальные объекты — 618 записей, 75 classnames

### Замки и дворцы — 55 записей, 19 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Castle_Bastion2_Desert` | 19 |
| 2 | `Land_Castle_Bastion3_Desert` | 19 |
| 3 | `Land_TajbegPalace_BasementCell` | 1 |
| 4 | `Land_TajbegPalace_Left` | 1 |
| 5 | `Land_TajbegPalace_Left_Ghost` | 1 |
| 6 | `Land_TajbegPalace_Middle` | 1 |
| 7 | `Land_TajbegPalace_Middle_Ghost` | 1 |
| 8 | `Land_TajbegPalace_Platform_01` | 1 |
| 9 | `Land_TajbegPalace_Platform_02` | 1 |
| 10 | `Land_TajbegPalace_Platform_03` | 1 |
| 11 | `Land_TajbegPalace_Platform_04` | 1 |
| 12 | `Land_TajbegPalace_Platform_05` | 1 |
| 13 | `Land_TajbegPalace_Platform_06` | 1 |
| 14 | `Land_TajbegPalace_Platform_07` | 1 |
| 15 | `Land_TajbegPalace_Platform_08` | 1 |
| 16 | `Land_TajbegPalace_Platform_Basement_01` | 1 |
| 17 | `Land_TajbegPalace_Platform_Basement_02` | 1 |
| 18 | `Land_TajbegPalace_Right` | 1 |
| 19 | `Land_TajbegPalace_Right_Ghost` | 1 |

### Мечети и минареты — 33 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mosque_Big_Wall` | 14 |
| 2 | `Land_Minaret2` | 5 |
| 3 | `Land_Mosque_Big_Minaret2` | 4 |
| 4 | `Land_Mosque_Big_Wall_Corner` | 4 |
| 5 | `Land_Mosque_Big_Gate` | 3 |
| 6 | `Land_Mosque_Big_Side` | 2 |
| 7 | `Land_Mosque_Big_Main` | 1 |

### Кладбища и кресты — 85 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mausoleum_Small2` | 44 |
| 2 | `Land_Mausoleum_Small1` | 31 |
| 3 | `Land_Mausoleum_Small2_Dam` | 5 |
| 4 | `Land_Mausoleum_Small1_Dam3` | 3 |
| 5 | `Land_Mausoleum_Small1_Dam1` | 2 |

### Памятники и статуи — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 1 |

### Аэродромы — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Airport_Small_Hangar2` | 1 |

### Лагеря и турбазы — 245 записей, 21 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_TradTent_Small` | 53 |
| 2 | `Land_TradTent_Medium1` | 38 |
| 3 | `Land_TradTent_Medium2` | 35 |
| 4 | `Land_TradTent_Medium3` | 33 |
| 5 | `Land_TradTent_Large` | 30 |
| 6 | `Land_Refugee_ContainerHabitat_1` | 11 |
| 7 | `Land_Refugee_ContainerHabitat_3` | 11 |
| 8 | `Land_Refugee_ContainerHabitat_4` | 11 |
| 9 | `Land_Refugee_ContainerHabitat_2` | 7 |
| 10 | `Land_Refugee_Tent_Big5_3` | 3 |
| 11 | `Land_Refugee_Tent_Big1_7` | 2 |
| 12 | `Land_Refugee_Tent_Big5_2` | 2 |
| 13 | `Land_Refugee_Tent_Big1_1` | 1 |
| 14 | `Land_Refugee_Tent_Big1_2` | 1 |
| 15 | `Land_Refugee_Tent_Big1_3` | 1 |
| 16 | `Land_Refugee_Tent_Big1_4` | 1 |
| 17 | `Land_Refugee_Tent_Big1_5` | 1 |
| 18 | `Land_Refugee_Tent_Big1_6` | 1 |
| 19 | `Land_Refugee_Tent_Big5_1` | 1 |
| 20 | `Land_Refugee_Tent_Big5_4` | 1 |
| 21 | `Land_Refugee_Tent_Big5_5` | 1 |

### Гостиницы и виллы — 5 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Caravanserai_Back` | 1 |
| 2 | `Land_Caravanserai_Front` | 1 |
| 3 | `Land_Villa_Dam1` | 1 |
| 4 | `Land_Villa_Dam2` | 1 |
| 5 | `Land_Villa_Dam3` | 1 |

### Автозаправки — 83 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Takistan` | 69 |
| 2 | `Land_FuelStation_Build_Takistan` | 14 |

### Радио- и телецентры — 14 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tower_TC1` | 4 |
| 2 | `Land_Tower_TC6` | 4 |
| 3 | `Land_Tower_TC3_Red` | 2 |
| 4 | `Land_Tower_TC5` | 2 |
| 5 | `Land_Radio_building` | 1 |
| 6 | `Land_Tower_TC3_Grey` | 1 |

### Рынки — 7 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Bazaar_Corner` | 3 |
| 2 | `Land_Bazaar_Left` | 3 |
| 3 | `Land_Bazaar_Flat_Half` | 1 |

### Пограничные переходы — 88 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Border_01_Guardhouse` | 49 |
| 2 | `Land_Border_02_Guardhouse` | 32 |
| 3 | `Land_Border_03_Guardhouse_TK` | 4 |
| 4 | `Land_Border_03_Guardhouse_AD` | 3 |

### Научные объекты — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_ResearchInstitute_Mirnyy` | 1 |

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
