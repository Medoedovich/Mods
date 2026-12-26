# Sakhal: объекты карты по группам редактора

**11364 объектов building/house · 441 точных classnames · 9 категорий · 59 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.json).

Проверка: все 441 classnames распределены по одному разу, сумма количества до и после группировки — 11364. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/sakhal-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 114 | 5496 | 19 |
| Промышленные объекты | 111 | 1853 | 21 |
| Военные объекты | 64 | 637 | 1 |
| Остовы | 69 | 1899 | 7 |
| Стены и ограждения | 36 | 996 | 1 |
| Знаки и указатели | 6 | 39 | 1 |
| Руины | 14 | 299 | 1 |
| Специальные объекты | 26 | 95 | 7 |
| Без категории | 1 | 50 | 1 |

## Жилые здания — 5496 записей, 114 classnames

### Сараи — 1594 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_W3` | 268 |
| 2 | `Land_Shed_W6` | 212 |
| 3 | `Land_Shed_W2` | 199 |
| 4 | `Land_Shed_W1` | 197 |
| 5 | `Land_Shed_W5` | 161 |
| 6 | `Land_Shed_W4` | 151 |
| 7 | `Land_Shed_M3` | 142 |
| 8 | `Land_Shed_M1` | 139 |
| 9 | `Land_Shed_M4` | 125 |

### Офисы — 27 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Office2` | 8 |
| 2 | `Land_Office2_Ghost1` | 8 |
| 3 | `Land_Office2_Ghost2` | 8 |
| 4 | `Land_Office1` | 3 |

### Разное — 1640 записей, 16 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Dry` | 287 |
| 2 | `Land_Misc_Polytunnel` | 238 |
| 3 | `Land_Misc_Greenhouse` | 226 |
| 4 | `Land_Misc_Toilet_Mobile` | 180 |
| 5 | `Land_Misc_DogHouse` | 168 |
| 6 | `Land_misc_chickenCoop` | 119 |
| 7 | `Land_Misc_Table_Large_Spawn` | 95 |
| 8 | `Land_Misc_Table_Market_Spawn` | 63 |
| 9 | `Land_OutsideThermometer_1` | 60 |
| 10 | `Land_OutsideThermometer` | 55 |
| 11 | `Land_OutsideThermometer_2_wall` | 54 |
| 12 | `Land_OutsideThermometer_2` | 39 |
| 13 | `Land_Misc_FireBarrel_Blue` | 14 |
| 14 | `Land_Misc_FireBarrel_Green` | 14 |
| 15 | `Land_Misc_FireBarrel_Red` | 14 |
| 16 | `Land_Misc_FireBarrel_Yellow` | 14 |

### Дома — 1137 записей, 45 classnames

#### Дом 1W — 940 записей, 31 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1W13_Dam_NoIvy` | 59 |
| 2 | `Land_House_1W14_Dam` | 52 |
| 3 | `Land_House_1W15_Dam` | 50 |
| 4 | `Land_House_1W04` | 49 |
| 5 | `Land_House_1W10_Brown` | 44 |
| 6 | `Land_House_1W03_Yellow` | 34 |
| 7 | `Land_House_1W09` | 34 |
| 8 | `Land_House_1W03` | 33 |
| 9 | `Land_House_1W10` | 33 |
| 10 | `Land_House_1W11_Blue` | 33 |
| 11 | `Land_House_1W04_Yellow` | 32 |
| 12 | `Land_House_1W05` | 32 |
| 13 | `Land_House_1W05_Yellow` | 32 |
| 14 | `Land_House_1W01` | 30 |
| 15 | `Land_House_1W08_Brown` | 30 |
| 16 | `Land_House_1W12_Brown` | 30 |
| 17 | `Land_House_1W11` | 28 |
| 18 | `Land_House_1W02_Blue` | 27 |
| 19 | `Land_House_1W09_Yellow` | 27 |
| 20 | `Land_House_1W07_Green` | 26 |
| 21 | `Land_House_1W12` | 26 |
| 22 | `Land_House_1W08_Blue` | 25 |
| 23 | `Land_House_1W01_Red` | 24 |
| 24 | `Land_House_1W02` | 24 |
| 25 | `Land_House_1W06` | 24 |
| 26 | `Land_House_1W08` | 24 |
| 27 | `Land_House_1W06_Blue` | 23 |
| 28 | `Land_House_1W07` | 22 |
| 29 | `Land_House_1W14_Dam_Snow` | 14 |
| 30 | `Land_House_1W15_Dam_Snow` | 12 |
| 31 | `Land_House_1W13_Dam_Snow` | 7 |

#### Дом 2W — 152 записей, 8 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2W02` | 35 |
| 2 | `Land_House_2W01` | 31 |
| 3 | `Land_House_2W01_Yellow` | 31 |
| 4 | `Land_House_2W04_Yellow` | 15 |
| 5 | `Land_House_2W03` | 13 |
| 6 | `Land_House_2W03_Brown` | 11 |
| 7 | `Land_House_2W04_Blue` | 10 |
| 8 | `Land_House_2W04` | 6 |

#### Дом 2B — 29 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2B01` | 10 |
| 2 | `Land_House_2B03` | 8 |
| 3 | `Land_House_2B04` | 6 |
| 4 | `Land_House_2B02` | 5 |

#### Пабы — 16 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1B01_Pub` | 8 |
| 2 | `Land_Village_Pub` | 8 |

### Городские здания — 16 записей, 10 classnames

#### Больницы — 3 записей, 3 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Hospital_East` | 1 |
| 2 | `Land_City_Hospital_Ghost1` | 1 |
| 3 | `Land_City_Hospital_Ghost2` | 1 |

#### Школы — 1 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_School_East` | 1 |

#### Пожарные части — 5 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_FireStation` | 5 |

#### Магазины — 2 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Store_WithStairs` | 2 |

#### Киоски — 5 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Stand_FastFood` | 2 |
| 2 | `Land_City_Stand_Grocery` | 1 |
| 3 | `Land_City_Stand_News1` | 1 |
| 4 | `Land_City_Stand_News2` | 1 |

### Многоквартирные дома — 234 записей, 12 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tenement_Medium` | 27 |
| 2 | `Land_Tenement_Medium_Ghost1` | 27 |
| 3 | `Land_Tenement_Medium_Ghost2` | 27 |
| 4 | `Land_Tenement_Small_Brown` | 25 |
| 5 | `Land_Tenement_Small_Brown_Ghost1` | 25 |
| 6 | `Land_Tenement_Small_Brown_Ghost2` | 25 |
| 7 | `Land_Tenement_Small_Yellow` | 16 |
| 8 | `Land_Tenement_Small_Yellow_Ghost1` | 16 |
| 9 | `Land_Tenement_Small_Yellow_Ghost2` | 16 |
| 10 | `Land_Tenement_Small_Brick` | 10 |
| 11 | `Land_Tenement_Small_Brick_Ghost1` | 10 |
| 12 | `Land_Tenement_Small_Brick_Ghost2` | 10 |

### Магазины — 10 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_Store_East` | 10 |

### Медицинские здания — 62 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Medical_Tent_Shower` | 22 |
| 2 | `Land_Medical_Tent_Big` | 19 |
| 3 | `Land_Village_HealthCare_East` | 7 |
| 4 | `Land_Village_HealthCare_Ghost1` | 7 |
| 5 | `Land_Village_HealthCare_Ghost2` | 7 |

### Полицейские участки — 5 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_PoliceStation_East` | 5 |

### Пожарные части — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mil_FireStation` | 1 |

### Автостанции и остановки — 33 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_BusStop_Village2` | 22 |
| 2 | `Land_BusStation_wall_bench` | 9 |
| 3 | `Land_BusStation_building` | 2 |

### Трущобы — 737 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Slum_House3` | 170 |
| 2 | `Land_Slum_House4` | 152 |
| 3 | `Land_Slum_House2` | 138 |
| 4 | `Land_Slum_House1` | 89 |
| 5 | `Land_Slum_House6` | 86 |
| 6 | `Land_Slum_House5` | 57 |
| 7 | `Land_Slum_House7` | 45 |

## Промышленные объекты — 1853 записей, 111 classnames

### Контейнеры — 390 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Container_1Aoh` | 138 |
| 2 | `Land_Container_1Bo` | 95 |
| 3 | `Land_Container_1Moh` | 85 |
| 4 | `Land_Container_1Mo` | 72 |

### Амбары — 29 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Barn_Wood2` | 22 |
| 2 | `Land_Barn_Wood1` | 7 |

### Фермерские постройки — 26 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_CowshedA` | 8 |
| 2 | `Land_Farm_CowshedC` | 8 |
| 3 | `Land_Farm_CowshedB` | 4 |
| 4 | `Land_Farm_WaterTower_Small` | 4 |
| 5 | `Land_Farm_Hopper` | 2 |

### Цементный завод — 27 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_Hall2_Grey` | 7 |
| 2 | `Land_CementWorks_ExpeditionA` | 4 |
| 3 | `Land_CementWorks_Hall2_Brick` | 4 |
| 4 | `Land_CementWorks_ExpeditionB` | 3 |
| 5 | `Land_CementWorks_ExpeditionC` | 3 |
| 6 | `Land_CementWorks_Hall1` | 3 |
| 7 | `Land_CementWorks_MillA` | 1 |
| 8 | `Land_CementWorks_MillB` | 1 |
| 9 | `Land_CementWorks_MillC` | 1 |

### Угольные предприятия — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CoalPlant_Main` | 2 |

### Фабрики — 19 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Factory_Small` | 15 |
| 2 | `Land_Factory_Lathes` | 4 |

### Мастерские и ремонт — 231 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Workshop1` | 71 |
| 2 | `Land_Workshop3` | 41 |
| 3 | `Land_Workshop2` | 39 |
| 4 | `Land_Workshop5` | 34 |
| 5 | `Land_Workshop4` | 29 |
| 6 | `Land_Repair_Center` | 13 |
| 7 | `Land_Workshop_FuelStation` | 4 |

### Гаражи — 194 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 92 |
| 2 | `Land_Garage_Small` | 33 |
| 3 | `Land_Garage_Row_Big` | 21 |
| 4 | `Land_Garage_Big` | 19 |
| 5 | `Land_Garage_Office` | 15 |
| 6 | `Land_Garage_Medium` | 7 |
| 7 | `Land_Garage_Tall` | 7 |

### Промышленные здания — 65 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Guardhouse` | 34 |
| 2 | `Land_Water_Station` | 31 |

### Стройки — 6 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Construction_Crane` | 3 |
| 2 | `Land_Construction_Building` | 1 |
| 3 | `Land_Construction_House1` | 1 |
| 4 | `Land_Construction_House2` | 1 |

### Сараи и навесы — 90 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_Closed2` | 47 |
| 2 | `Land_Shed_Closed` | 23 |
| 3 | `Land_Shed_Closed_Small2` | 11 |
| 4 | `Land_Shed_Closed_Small1` | 9 |

### Лесопилки — 18 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Sawmill_Illuminanttower` | 15 |
| 2 | `Land_Sawmill_Building` | 3 |

### Шахты — 3 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mine_Building` | 3 |

### Карьеры — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Quarry_Main` | 2 |

### Энергетика — 86 записей, 20 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_DieselPowerPlant_Tank_Small` | 21 |
| 2 | `Land_DieselPowerPlant_Tank_Big` | 12 |
| 3 | `Land_Power_Transformer_Build` | 12 |
| 4 | `Land_Geoplant_Well_Round` | 10 |
| 5 | `Land_Geoplant_Well_Edgy` | 9 |
| 6 | `Land_Power_Station` | 7 |
| 7 | `Land_Geoplant_CoolingStack` | 2 |
| 8 | `Land_DieselPowerPlant_Building` | 1 |
| 9 | `Land_Geoplant_Corridor_Main` | 1 |
| 10 | `Land_Geoplant_DrillTower` | 1 |
| 11 | `Land_Geoplant_MainHall_Left` | 1 |
| 12 | `Land_Geoplant_MainHall_Middle` | 1 |
| 13 | `Land_Geoplant_MainHall_Right` | 1 |
| 14 | `Land_Geoplant_MaintenanceHall` | 1 |
| 15 | `Land_Geoplant_MaintenanceHall_Corridor` | 1 |
| 16 | `Land_Geoplant_OpenTank` | 1 |
| 17 | `Land_Geoplant_PipeHall` | 1 |
| 18 | `Land_Geoplant_PowerHall` | 1 |
| 19 | `Land_Geoplant_PowerHall_Corridor` | 1 |
| 20 | `Land_Geoplant_PowerHall_Pole` | 1 |

### Порты и причалы — 319 записей, 16 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Buoy` | 76 |
| 2 | `Land_MooringBuoy` | 70 |
| 3 | `Land_Pier_Concrete5_Ladder` | 42 |
| 4 | `Land_Pier_Concrete4_Ladders` | 23 |
| 5 | `Land_Pier_Wooden3_Ladder` | 16 |
| 6 | `Land_Pier_Crane_A` | 14 |
| 7 | `Land_Pier_Crane_B` | 14 |
| 8 | `Land_Lighthouse` | 13 |
| 9 | `Land_Pier_Crane2_Base` | 13 |
| 10 | `Land_Pier_Crane2_Top` | 13 |
| 11 | `Land_Boathouse` | 10 |
| 12 | `Land_Pier_Floating_50m` | 6 |
| 13 | `Land_DryDock_End` | 4 |
| 14 | `Land_DryDock_Middle` | 2 |
| 15 | `Land_Pier_Floating_Bridge` | 2 |
| 16 | `Land_Pier_Crane_Submarine` | 1 |

### Складские площадки — 22 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Conveyor_End` | 9 |
| 2 | `Land_Stockyard_Reclaimer` | 7 |
| 3 | `Land_Stockyard_Crusher` | 2 |
| 4 | `Land_Stockyard_Shiploader` | 2 |
| 5 | `Land_Stockyard_Shiploader_Arm` | 2 |

### Резервуары — 98 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 47 |
| 2 | `Land_Tank_Big` | 36 |
| 3 | `Land_Tank_Big2` | 8 |
| 4 | `Land_Tank_Big3` | 7 |

### Трубопроводы — 49 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerL` | 20 |
| 2 | `Land_Pipe_Big_CornerR` | 13 |
| 3 | `Land_Pipe_Big_Ground1` | 6 |
| 4 | `Land_Pipe_Big_BuildR` | 4 |
| 5 | `Land_Pipe_Big_BuildL` | 3 |
| 6 | `Land_Pipe_Big_Ground2` | 3 |

### Дымовые трубы — 12 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |
| 2 | `Land_Smokestack_Big` | 2 |
| 3 | `Land_Smokestack_Brick` | 2 |
| 4 | `Land_Smokestack_Medium` | 2 |

### Разное — 165 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static_Frozen` | 69 |
| 2 | `Land_Misc_Through_Trailer_Frozen` | 47 |
| 3 | `Land_Misc_Pallet_Spawn` | 21 |
| 4 | `Land_Misc_WoodenCrate_Spawn` | 17 |
| 5 | `Land_Misc_Scaffolding` | 11 |

## Военные объекты — 637 записей, 64 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Roadblock_WoodenCrate` | 158 |
| 2 | `Land_Roadblock_Table` | 102 |
| 3 | `Land_Mil_Tower_Small` | 59 |
| 4 | `Land_Bunker3_2` | 23 |
| 5 | `Land_Mil_Guardhouse1` | 20 |
| 6 | `Land_Mil_Barracks3` | 13 |
| 7 | `Land_Bunker3_1` | 12 |
| 8 | `Land_Mil_Barracks2` | 12 |
| 9 | `Land_Mil_Barracks4` | 12 |
| 10 | `Land_Mil_GuardBox_Brown` | 12 |
| 11 | `Land_Mil_GuardTower` | 12 |
| 12 | `Land_Tisy_Garages2_Sakhal` | 12 |
| 13 | `Land_Mil_CamoNet_Roof_east` | 10 |
| 14 | `Land_Mil_ControlTower_East` | 9 |
| 15 | `Land_Mil_Tent_Big1_3` | 9 |
| 16 | `Land_Mil_Tent_Big2_3` | 9 |
| 17 | `Land_Tisy_Garages3` | 9 |
| 18 | `Land_Mil_Barracks_Round` | 8 |
| 19 | `Land_Mil_Tent_Big1_2` | 8 |
| 20 | `Land_Mil_Barracks1` | 7 |
| 21 | `Land_Mil_Barracks5` | 7 |
| 22 | `Land_Mil_Tent_Big4` | 7 |
| 23 | `Land_Tisy_KitchenRoom` | 7 |
| 24 | `Land_Mil_Barracks6_Ghost1` | 6 |
| 25 | `Land_Mil_Barracks6_Ghost2` | 6 |
| 26 | `Land_Mil_Barracks6_Old` | 6 |
| 27 | `Land_Mil_Airfield_HQ` | 5 |
| 28 | `Land_Mil_Fortified_Nest_Big` | 4 |
| 29 | `Land_Mil_Fortified_Nest_Small` | 4 |
| 30 | `Land_Mil_Guardhouse2` | 4 |
| 31 | `Land_Mil_ReinforcedTank1_Sakhal` | 4 |
| 32 | `Land_Mil_ReinforcedTank2_Sakhal` | 4 |
| 33 | `Land_Mil_Tent_Big1_4` | 4 |
| 34 | `Land_Mil_Tent_Big3` | 4 |
| 35 | `Land_Mil_GuardShed` | 3 |
| 36 | `Land_Mil_Radome_Small` | 3 |
| 37 | `Land_Mil_Tent_Big1_5` | 3 |
| 38 | `Land_Mil_Tent_Big2_1` | 3 |
| 39 | `Land_Mil_Tent_Big2_5` | 3 |
| 40 | `Land_Tisy_Barracks` | 3 |
| 41 | `Land_Mil_GuardHouse3` | 2 |
| 42 | `Land_Mil_Tent_Big2_2` | 2 |
| 43 | `Land_Tisy_LaunchControl` | 2 |
| 44 | `Land_Tisy_RadarPlatform_Top` | 2 |
| 45 | `Land_WarheadStorage_Entrance` | 2 |
| 46 | `Land_WarheadStorage_Entrance_Roof` | 2 |
| 47 | `Land_WarheadStorage_Top` | 2 |
| 48 | `Land_Airfield_Radar_Tall` | 1 |
| 49 | `Land_Airfield_ServiceHangar_L` | 1 |
| 50 | `Land_Airfield_ServiceHangar_R` | 1 |
| 51 | `Land_Mil_Antena_K7` | 1 |
| 52 | `Land_Mil_Radome_Big` | 1 |
| 53 | `Land_Mil_Tent_Big1_1` | 1 |
| 54 | `Land_Mil_Tent_Big2_4` | 1 |
| 55 | `Land_Tisy_Base_cooler` | 1 |
| 56 | `Land_Tisy_BigHangar_A` | 1 |
| 57 | `Land_Tisy_BigHangar_B` | 1 |
| 58 | `Land_WarheadStorage_Bunker_Facility` | 1 |
| 59 | `Land_WarheadStorage_Main` | 1 |
| 60 | `Land_WarheadStorage_PowerStation` | 1 |
| 61 | `Land_WarheadStorage_Room1` | 1 |
| 62 | `Land_WarheadStorage_Room2` | 1 |
| 63 | `Land_WarheadStorage_Room3` | 1 |
| 64 | `Land_WarheadStorage_Room4` | 1 |

## Остовы — 1899 записей, 69 classnames

### Наземная техника — 1473 записей, 45 classnames

#### Грузовики — 325 записей, 10 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_wreck_truck01_aban1_orange` | 58 |
| 2 | `Land_wreck_truck01_aban2_orange` | 54 |
| 3 | `Land_wreck_truck01_aban1_green` | 43 |
| 4 | `Land_wreck_truck01_aban2_blue` | 42 |
| 5 | `Land_wreck_truck01_aban2_green` | 41 |
| 6 | `Land_wreck_truck01_aban1_blue` | 36 |
| 7 | `Land_Wreck_V3S` | 19 |
| 8 | `Land_wreck_truck01_aban2_firetruck` | 14 |
| 9 | `Land_wreck_truck01_aban1_firetruck` | 10 |
| 10 | `Land_Wreck_Mining_HaulTruck` | 8 |

#### Седаны — 349 записей, 12 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_sed02_aban1_yellow` | 46 |
| 2 | `Land_Wreck_sed02_aban2_grey` | 36 |
| 3 | `Land_Wreck_sed02_aban1_grey` | 33 |
| 4 | `Land_Wreck_sed01_aban1_white` | 32 |
| 5 | `Land_Wreck_sed01_aban1_wine` | 31 |
| 6 | `Land_Wreck_sed02_aban2_yellow` | 30 |
| 7 | `Land_Wreck_sed02_aban2_red` | 27 |
| 8 | `Land_Wreck_sed02_aban1_red` | 26 |
| 9 | `Land_Wreck_sed01_aban2_black` | 25 |
| 10 | `Land_Wreck_sed01_aban1_black` | 21 |
| 11 | `Land_Wreck_sed01_aban2_white` | 21 |
| 12 | `Land_Wreck_sed01_aban2_wine` | 21 |

#### Внедорожники — 294 записей, 7 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 69 |
| 2 | `Land_Wreck_hb01_aban1_white` | 43 |
| 3 | `Land_Wreck_hb01_aban2_white` | 42 |
| 4 | `Land_Wreck_hb01_aban1_green` | 40 |
| 5 | `Land_Wreck_hb01_aban1_blue` | 35 |
| 6 | `Land_Wreck_hb01_aban2_blue` | 35 |
| 7 | `Land_Wreck_hb01_aban2_green` | 30 |

#### Хэтчбеки — 158 записей, 6 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban1_red` | 38 |
| 2 | `Land_Wreck_hb02_aban2_black` | 33 |
| 3 | `Land_Wreck_hb02_aban2_blue` | 25 |
| 4 | `Land_Wreck_hb02_aban1_blue` | 23 |
| 5 | `Land_Wreck_hb02_aban2_red` | 20 |
| 6 | `Land_Wreck_hb02_aban1_black` | 19 |

#### Прочая наземная техника — 347 записей, 10 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Trailer_Closed` | 84 |
| 2 | `Land_Wreck_Tractor` | 69 |
| 3 | `Land_Wreck_Caravan_MRust` | 43 |
| 4 | `Land_Wreck_Caravan_MGreen` | 41 |
| 5 | `Land_Wreck_Caravan_WBrown` | 40 |
| 6 | `Land_Wreck_Caravan_WGreen` | 34 |
| 7 | `Land_Wreck_Ikarus` | 26 |
| 8 | `Land_Wreck_Harverster` | 5 |
| 9 | `Land_Wreck_Mining_Excavator` | 3 |
| 10 | `Land_Wreck_Harvester_head_trailer` | 2 |

### Авиация — 8 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Static_Mi8_Civilian` | 5 |
| 2 | `Land_Static_An2` | 2 |
| 3 | `Land_Wreck_Mi8_Civilian` | 1 |

### Суда и лодки — 418 записей, 21 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small1` | 84 |
| 2 | `Land_Boat_Small2` | 66 |
| 3 | `Land_Boat_Small3` | 52 |
| 4 | `Land_Boat_Small8_Blue` | 50 |
| 5 | `Land_Boat_Small8_Red` | 44 |
| 6 | `Land_Boat_Small10_Red` | 19 |
| 7 | `Land_Boat_Small10_Blue` | 18 |
| 8 | `Land_Boat_Small7` | 17 |
| 9 | `Land_Boat_Small4` | 16 |
| 10 | `Land_Boat_Small5` | 14 |
| 11 | `Land_Boat_Small9` | 12 |
| 12 | `Land_Boat_Small6` | 9 |
| 13 | `Land_Ship_Medium2` | 6 |
| 14 | `Land_Submarine_Back` | 2 |
| 15 | `Land_Submarine_Front` | 2 |
| 16 | `Land_Submarine_Middle` | 2 |
| 17 | `Land_Ship_Big_BackA` | 1 |
| 18 | `Land_Ship_Big_BackB` | 1 |
| 19 | `Land_Ship_Big_Castle` | 1 |
| 20 | `Land_Ship_Big_FrontA` | 1 |
| 21 | `Land_Ship_Big_FrontB` | 1 |

## Стены и ограждения — 996 записей, 36 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Знаки и указатели — 39 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Bilboard_notacola` | 8 |
| 2 | `Land_Bilboard_likery_bardak` | 7 |
| 3 | `Land_Bilboard_vodka` | 7 |
| 4 | `Land_Bilboard_Beach` | 6 |
| 5 | `Land_Bilboard_Bienvenudo` | 6 |
| 6 | `Land_Bilboard_strana_noveho_radu` | 5 |

## Руины — 299 записей, 14 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Ruin_Slum_House4` | 80 |
| 2 | `Land_Ruin_Slum_House3` | 69 |
| 3 | `Land_Ruin_Slum_House2` | 42 |
| 4 | `Land_Ruin_House_1W05` | 35 |
| 5 | `Land_Ruin_Camp_House` | 25 |
| 6 | `Land_Ruin_House_1W02` | 12 |
| 7 | `Land_Ruin_House_1W03` | 11 |
| 8 | `Land_Ruin_Chimney` | 7 |
| 9 | `Land_Ruin_HouseBig3_NoIvy_Half` | 5 |
| 10 | `Land_Ruin_Shed_Closed2` | 5 |
| 11 | `Land_Ruin_House_1W06` | 4 |
| 12 | `Land_Ruin_House_1W01` | 2 |
| 13 | `Land_Ruin_HouseBig1_NoIvy_Half` | 1 |
| 14 | `Land_Ruin_HouseBig2_NoIvy_Half` | 1 |

## Специальные объекты — 95 записей, 26 classnames

### Церкви и часовни — 11 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Chapel` | 6 |
| 2 | `Land_Church3` | 2 |
| 3 | `Land_Chapel2_White_Dam` | 1 |
| 4 | `Land_Church2_1` | 1 |
| 5 | `Land_Church2_2` | 1 |

### Аэродромы — 4 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Airport_Small_Hangar2` | 2 |
| 2 | `Land_Airport_Small_Hangar` | 1 |
| 3 | `Land_Airport_Small_Main` | 1 |

### Гостиницы и виллы — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Hotel` | 1 |

### Автозаправки — 34 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 28 |
| 2 | `Land_FuelStation_Build` | 6 |

### Радио- и телецентры — 21 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tower_TC6` | 7 |
| 2 | `Land_Tower_TC1` | 5 |
| 3 | `Land_Tower_TC5` | 4 |
| 4 | `Land_Tower_TC3_Grey` | 2 |
| 5 | `Land_Radio_building_East` | 1 |
| 6 | `Land_Radio_PanelBig` | 1 |
| 7 | `Land_Tower_TC3_Red` | 1 |

### Парки аттракционов — 18 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 10 |
| 2 | `Land_Lunapark_Carousel_Small` | 3 |
| 3 | `Land_Lunapark_Shooting_Gallery` | 2 |
| 4 | `Land_Lunapark_Autodrome` | 1 |
| 5 | `Land_Lunapark_Carousel_Swan` | 1 |
| 6 | `Land_Lunapark_Ferris_wheel` | 1 |

### Научные объекты — 6 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_MobileLaboratory` | 4 |
| 2 | `Land_MobileLaboratory_Ruin` | 2 |

## Без категории — 50 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `EffectArea` | 50 |
