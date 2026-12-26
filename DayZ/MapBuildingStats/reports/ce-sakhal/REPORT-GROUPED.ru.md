# Sakhal: частотность CE по группам редактора

**8332 записей ce · 304 точных classnames · 6 категорий · 53 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — только `mapgrouppos.xml`. Охват — зарегистрированные статические группы CE. Это не полный подсчёт всех зданий карты. Некоторые группы включают остовы, контейнеры, теплицы и другие лут-объекты; состав сохранён, как в редакторе.

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](classnames.csv), [проверка группировки](grouping-source.json).

Проверка: все 304 classnames распределены по одному разу, сумма количества до и после группировки — 8332. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/sakhal-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Записей CE | Групп |
|---|---:|---:|---:|
| Жилые здания | 105 | 5052 | 19 |
| Промышленные объекты | 70 | 1268 | 18 |
| Военные объекты | 54 | 448 | 1 |
| Остовы | 54 | 1510 | 7 |
| Руины | 3 | 7 | 1 |
| Специальные объекты | 18 | 47 | 7 |

## Жилые здания — 5052 записей, 105 classnames

### Сараи — 1594 записей, 9 classnames


| Место в группе | Точный classname | Записей CE |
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


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Office2` | 8 |
| 2 | `Land_Office2_Ghost1` | 8 |
| 3 | `Land_Office2_Ghost2` | 8 |
| 4 | `Land_Office1` | 3 |

### Разное — 1196 записей, 7 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Dry` | 287 |
| 2 | `Land_Misc_Polytunnel` | 238 |
| 3 | `Land_Misc_Greenhouse` | 226 |
| 4 | `Land_Misc_DogHouse` | 168 |
| 5 | `Land_misc_chickenCoop` | 119 |
| 6 | `Land_Misc_Table_Large_Spawn` | 95 |
| 7 | `Land_Misc_Table_Market_Spawn` | 63 |

### Дома — 1137 записей, 45 classnames

#### Дом 1W — 940 записей, 31 classnames

| Место в группе | Точный classname | Записей CE |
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

| Место в группе | Точный classname | Записей CE |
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

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_House_2B01` | 10 |
| 2 | `Land_House_2B03` | 8 |
| 3 | `Land_House_2B04` | 6 |
| 4 | `Land_House_2B02` | 5 |

#### Пабы — 16 записей, 2 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_House_1B01_Pub` | 8 |
| 2 | `Land_Village_Pub` | 8 |

### Городские здания — 16 записей, 10 classnames

#### Больницы — 3 записей, 3 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Hospital_East` | 1 |
| 2 | `Land_City_Hospital_Ghost1` | 1 |
| 3 | `Land_City_Hospital_Ghost2` | 1 |

#### Школы — 1 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_School_East` | 1 |

#### Пожарные части — 5 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_FireStation` | 5 |

#### Магазины — 2 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Store_WithStairs` | 2 |

#### Киоски — 5 записей, 4 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Stand_FastFood` | 2 |
| 2 | `Land_City_Stand_Grocery` | 1 |
| 3 | `Land_City_Stand_News1` | 1 |
| 4 | `Land_City_Stand_News2` | 1 |

### Многоквартирные дома — 234 записей, 12 classnames


| Место в группе | Точный classname | Записей CE |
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


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Village_Store_East` | 10 |

### Медицинские здания — 62 записей, 5 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Medical_Tent_Shower` | 22 |
| 2 | `Land_Medical_Tent_Big` | 19 |
| 3 | `Land_Village_HealthCare_East` | 7 |
| 4 | `Land_Village_HealthCare_Ghost1` | 7 |
| 5 | `Land_Village_HealthCare_Ghost2` | 7 |

### Полицейские участки — 5 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Village_PoliceStation_East` | 5 |

### Пожарные части — 1 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Mil_FireStation` | 1 |

### Автостанции и остановки — 33 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_BusStop_Village2` | 22 |
| 2 | `Land_BusStation_wall_bench` | 9 |
| 3 | `Land_BusStation_building` | 2 |

### Трущобы — 737 записей, 7 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Slum_House3` | 170 |
| 2 | `Land_Slum_House4` | 152 |
| 3 | `Land_Slum_House2` | 138 |
| 4 | `Land_Slum_House1` | 89 |
| 5 | `Land_Slum_House6` | 86 |
| 6 | `Land_Slum_House5` | 57 |
| 7 | `Land_Slum_House7` | 45 |

## Промышленные объекты — 1268 записей, 70 classnames

### Контейнеры — 390 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Container_1Aoh` | 138 |
| 2 | `Land_Container_1Bo` | 95 |
| 3 | `Land_Container_1Moh` | 85 |
| 4 | `Land_Container_1Mo` | 72 |

### Амбары — 29 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Barn_Wood2` | 22 |
| 2 | `Land_Barn_Wood1` | 7 |

### Фермерские постройки — 20 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Farm_CowshedA` | 8 |
| 2 | `Land_Farm_CowshedC` | 8 |
| 3 | `Land_Farm_CowshedB` | 4 |

### Цементный завод — 26 записей, 8 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_CementWorks_Hall2_Grey` | 7 |
| 2 | `Land_CementWorks_ExpeditionA` | 4 |
| 3 | `Land_CementWorks_Hall2_Brick` | 4 |
| 4 | `Land_CementWorks_ExpeditionB` | 3 |
| 5 | `Land_CementWorks_ExpeditionC` | 3 |
| 6 | `Land_CementWorks_Hall1` | 3 |
| 7 | `Land_CementWorks_MillB` | 1 |
| 8 | `Land_CementWorks_MillC` | 1 |

### Угольные предприятия — 2 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_CoalPlant_Main` | 2 |

### Фабрики — 19 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Factory_Small` | 15 |
| 2 | `Land_Factory_Lathes` | 4 |

### Мастерские и ремонт — 231 записей, 7 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Workshop1` | 71 |
| 2 | `Land_Workshop3` | 41 |
| 3 | `Land_Workshop2` | 39 |
| 4 | `Land_Workshop5` | 34 |
| 5 | `Land_Workshop4` | 29 |
| 6 | `Land_Repair_Center` | 13 |
| 7 | `Land_Workshop_FuelStation` | 4 |

### Гаражи — 187 записей, 6 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 92 |
| 2 | `Land_Garage_Small` | 33 |
| 3 | `Land_Garage_Row_Big` | 21 |
| 4 | `Land_Garage_Big` | 19 |
| 5 | `Land_Garage_Office` | 15 |
| 6 | `Land_Garage_Tall` | 7 |

### Промышленные здания — 65 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Guardhouse` | 34 |
| 2 | `Land_Water_Station` | 31 |

### Стройки — 6 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Construction_Crane` | 3 |
| 2 | `Land_Construction_Building` | 1 |
| 3 | `Land_Construction_House1` | 1 |
| 4 | `Land_Construction_House2` | 1 |

### Сараи и навесы — 90 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Shed_Closed2` | 47 |
| 2 | `Land_Shed_Closed` | 23 |
| 3 | `Land_Shed_Closed_Small2` | 11 |
| 4 | `Land_Shed_Closed_Small1` | 9 |

### Лесопилки — 18 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Sawmill_Illuminanttower` | 15 |
| 2 | `Land_Sawmill_Building` | 3 |

### Шахты — 3 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Mine_Building` | 3 |

### Карьеры — 2 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Quarry_Main` | 2 |

### Энергетика — 61 записей, 12 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_DieselPowerPlant_Tank_Small` | 21 |
| 2 | `Land_DieselPowerPlant_Tank_Big` | 12 |
| 3 | `Land_Power_Transformer_Build` | 12 |
| 4 | `Land_Power_Station` | 7 |
| 5 | `Land_Geoplant_CoolingStack` | 2 |
| 6 | `Land_DieselPowerPlant_Building` | 1 |
| 7 | `Land_Geoplant_Corridor_Main` | 1 |
| 8 | `Land_Geoplant_DrillTower` | 1 |
| 9 | `Land_Geoplant_MainHall_Middle` | 1 |
| 10 | `Land_Geoplant_MaintenanceHall` | 1 |
| 11 | `Land_Geoplant_PipeHall` | 1 |
| 12 | `Land_Geoplant_PowerHall` | 1 |

### Порты и причалы — 64 записей, 5 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Pier_Crane_A` | 14 |
| 2 | `Land_Pier_Crane_B` | 14 |
| 3 | `Land_Lighthouse` | 13 |
| 4 | `Land_Pier_Crane2_Top` | 13 |
| 5 | `Land_Boathouse` | 10 |

### Дымовые трубы — 6 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Smokestack_Big` | 2 |
| 2 | `Land_Smokestack_Brick` | 2 |
| 3 | `Land_Smokestack_Medium` | 2 |

### Разное — 49 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Misc_Pallet_Spawn` | 21 |
| 2 | `Land_Misc_WoodenCrate_Spawn` | 17 |
| 3 | `Land_Misc_Scaffolding` | 11 |

## Военные объекты — 448 записей, 54 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Roadblock_WoodenCrate` | 158 |
| 2 | `Land_Bunker3_2` | 23 |
| 3 | `Land_Mil_Guardhouse1` | 20 |
| 4 | `Land_Mil_Barracks3` | 13 |
| 5 | `Land_Bunker3_1` | 12 |
| 6 | `Land_Mil_Barracks2` | 12 |
| 7 | `Land_Mil_Barracks4` | 12 |
| 8 | `Land_Mil_GuardBox_Brown` | 12 |
| 9 | `Land_Mil_GuardTower` | 12 |
| 10 | `Land_Tisy_Garages2_Sakhal` | 12 |
| 11 | `Land_Mil_ControlTower_East` | 9 |
| 12 | `Land_Mil_Tent_Big1_3` | 9 |
| 13 | `Land_Mil_Tent_Big2_3` | 9 |
| 14 | `Land_Tisy_Garages3` | 9 |
| 15 | `Land_Mil_Barracks_Round` | 8 |
| 16 | `Land_Mil_Tent_Big1_2` | 8 |
| 17 | `Land_Mil_Barracks1` | 7 |
| 18 | `Land_Mil_Barracks5` | 7 |
| 19 | `Land_Mil_Tent_Big4` | 7 |
| 20 | `Land_Tisy_KitchenRoom` | 7 |
| 21 | `Land_Mil_Barracks6_Ghost1` | 6 |
| 22 | `Land_Mil_Barracks6_Ghost2` | 6 |
| 23 | `Land_Mil_Barracks6_Old` | 6 |
| 24 | `Land_Mil_Airfield_HQ` | 5 |
| 25 | `Land_Mil_Fortified_Nest_Big` | 4 |
| 26 | `Land_Mil_Fortified_Nest_Small` | 4 |
| 27 | `Land_Mil_Guardhouse2` | 4 |
| 28 | `Land_Mil_Tent_Big1_4` | 4 |
| 29 | `Land_Mil_Tent_Big3` | 4 |
| 30 | `Land_Mil_GuardShed` | 3 |
| 31 | `Land_Mil_Tent_Big1_5` | 3 |
| 32 | `Land_Mil_Tent_Big2_1` | 3 |
| 33 | `Land_Mil_Tent_Big2_5` | 3 |
| 34 | `Land_Tisy_Barracks` | 3 |
| 35 | `Land_Mil_GuardHouse3` | 2 |
| 36 | `Land_Mil_Tent_Big2_2` | 2 |
| 37 | `Land_Tisy_LaunchControl` | 2 |
| 38 | `Land_Tisy_RadarPlatform_Top` | 2 |
| 39 | `Land_Airfield_Radar_Tall` | 1 |
| 40 | `Land_Airfield_ServiceHangar_L` | 1 |
| 41 | `Land_Airfield_ServiceHangar_R` | 1 |
| 42 | `Land_Mil_Radome_Big` | 1 |
| 43 | `Land_Mil_Tent_Big1_1` | 1 |
| 44 | `Land_Mil_Tent_Big2_4` | 1 |
| 45 | `Land_Tisy_Base_cooler` | 1 |
| 46 | `Land_Tisy_BigHangar_A` | 1 |
| 47 | `Land_Tisy_BigHangar_B` | 1 |
| 48 | `Land_WarheadStorage_Bunker_Facility` | 1 |
| 49 | `Land_WarheadStorage_Main` | 1 |
| 50 | `Land_WarheadStorage_PowerStation` | 1 |
| 51 | `Land_WarheadStorage_Room1` | 1 |
| 52 | `Land_WarheadStorage_Room2` | 1 |
| 53 | `Land_WarheadStorage_Room3` | 1 |
| 54 | `Land_WarheadStorage_Room4` | 1 |

## Остовы — 1510 записей, 54 classnames

### Наземная техника — 1225 записей, 39 classnames

#### Грузовики — 306 записей, 9 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_wreck_truck01_aban1_orange` | 58 |
| 2 | `Land_wreck_truck01_aban2_orange` | 54 |
| 3 | `Land_wreck_truck01_aban1_green` | 43 |
| 4 | `Land_wreck_truck01_aban2_blue` | 42 |
| 5 | `Land_wreck_truck01_aban2_green` | 41 |
| 6 | `Land_wreck_truck01_aban1_blue` | 36 |
| 7 | `Land_wreck_truck01_aban2_firetruck` | 14 |
| 8 | `Land_wreck_truck01_aban1_firetruck` | 10 |
| 9 | `Land_Wreck_Mining_HaulTruck` | 8 |

#### Седаны — 349 записей, 12 classnames

| Место в группе | Точный classname | Записей CE |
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

#### Внедорожники — 225 записей, 6 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_hb01_aban1_white` | 43 |
| 2 | `Land_Wreck_hb01_aban2_white` | 42 |
| 3 | `Land_Wreck_hb01_aban1_green` | 40 |
| 4 | `Land_Wreck_hb01_aban1_blue` | 35 |
| 5 | `Land_Wreck_hb01_aban2_blue` | 35 |
| 6 | `Land_Wreck_hb01_aban2_green` | 30 |

#### Хэтчбеки — 158 записей, 6 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban1_red` | 38 |
| 2 | `Land_Wreck_hb02_aban2_black` | 33 |
| 3 | `Land_Wreck_hb02_aban2_blue` | 25 |
| 4 | `Land_Wreck_hb02_aban1_blue` | 23 |
| 5 | `Land_Wreck_hb02_aban2_red` | 20 |
| 6 | `Land_Wreck_hb02_aban1_black` | 19 |

#### Прочая наземная техника — 187 записей, 6 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_Caravan_MRust` | 43 |
| 2 | `Land_Wreck_Caravan_MGreen` | 41 |
| 3 | `Land_Wreck_Caravan_WBrown` | 40 |
| 4 | `Land_Wreck_Caravan_WGreen` | 34 |
| 5 | `Land_Wreck_Ikarus` | 26 |
| 6 | `Land_Wreck_Mining_Excavator` | 3 |

### Авиация — 6 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Static_Mi8_Civilian` | 5 |
| 2 | `Land_Wreck_Mi8_Civilian` | 1 |

### Суда и лодки — 279 записей, 13 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Boat_Small1` | 84 |
| 2 | `Land_Boat_Small2` | 66 |
| 3 | `Land_Boat_Small3` | 52 |
| 4 | `Land_Boat_Small10_Red` | 19 |
| 5 | `Land_Boat_Small10_Blue` | 18 |
| 6 | `Land_Boat_Small7` | 17 |
| 7 | `Land_Boat_Small9` | 12 |
| 8 | `Land_Ship_Medium2` | 6 |
| 9 | `Land_Ship_Big_BackA` | 1 |
| 10 | `Land_Ship_Big_BackB` | 1 |
| 11 | `Land_Ship_Big_Castle` | 1 |
| 12 | `Land_Ship_Big_FrontA` | 1 |
| 13 | `Land_Ship_Big_FrontB` | 1 |

## Руины — 7 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Ruin_HouseBig3_NoIvy_Half` | 5 |
| 2 | `Land_Ruin_HouseBig1_NoIvy_Half` | 1 |
| 3 | `Land_Ruin_HouseBig2_NoIvy_Half` | 1 |

## Специальные объекты — 47 записей, 18 classnames

### Церкви и часовни — 10 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Chapel` | 6 |
| 2 | `Land_Church3` | 2 |
| 3 | `Land_Chapel2_White_Dam` | 1 |
| 4 | `Land_Church2_2` | 1 |

### Аэродромы — 4 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Airport_Small_Hangar2` | 2 |
| 2 | `Land_Airport_Small_Hangar` | 1 |
| 3 | `Land_Airport_Small_Main` | 1 |

### Гостиницы и виллы — 1 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Hotel` | 1 |

### Автозаправки — 6 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_FuelStation_Build` | 6 |

### Радио- и телецентры — 17 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Tower_TC6` | 7 |
| 2 | `Land_Tower_TC1` | 5 |
| 3 | `Land_Tower_TC5` | 4 |
| 4 | `Land_Radio_building_East` | 1 |

### Парки аттракционов — 5 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Lunapark_Shooting_Gallery` | 2 |
| 2 | `Land_Lunapark_Autodrome` | 1 |
| 3 | `Land_Lunapark_Carousel_Swan` | 1 |
| 4 | `Land_Lunapark_Ferris_wheel` | 1 |

### Научные объекты — 4 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_MobileLaboratory` | 4 |
