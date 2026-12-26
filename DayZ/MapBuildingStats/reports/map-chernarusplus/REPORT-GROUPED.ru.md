# ChernarusPlus: объекты карты по группам редактора

**18461 объектов building/house · 424 точных classnames · 12 категорий · 70 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.json).

Проверка: все 424 classnames распределены по одному разу, сумма количества до и после группировки — 18461. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/chernarusplus-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 98 | 8613 | 23 |
| Промышленные объекты | 77 | 3073 | 20 |
| Военные объекты | 49 | 514 | 1 |
| Остовы | 57 | 2008 | 8 |
| Дороги и мосты | 2 | 2 | 1 |
| Железная дорога | 3 | 36 | 1 |
| Стены и ограждения | 27 | 1607 | 1 |
| Знаки и указатели | 25 | 160 | 1 |
| Руины | 1 | 30 | 1 |
| Специальные объекты | 60 | 727 | 11 |
| Водные объекты | 24 | 1682 | 1 |
| Без категории | 1 | 9 | 1 |

## Жилые здания — 8613 записей, 98 classnames

### Сараи — 2493 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_M3` | 418 |
| 2 | `Land_Shed_M1` | 411 |
| 3 | `Land_Shed_W2` | 357 |
| 4 | `Land_Shed_W3` | 341 |
| 5 | `Land_Shed_W1` | 313 |
| 6 | `Land_Shed_W5` | 241 |
| 7 | `Land_Shed_W6` | 203 |
| 8 | `Land_Shed_W4` | 121 |
| 9 | `Land_Shed_M4` | 88 |

### Офисы — 18 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Office2` | 9 |
| 2 | `Land_Office1` | 7 |
| 3 | `Land_Office_Municipal1` | 1 |
| 4 | `Land_Office_Municipal2` | 1 |

### Разное — 2659 записей, 14 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 505 |
| 2 | `Land_Misc_Toilet_Dry` | 439 |
| 3 | `Land_Lamp_City1_amp` | 352 |
| 4 | `Land_Misc_DogHouse` | 303 |
| 5 | `Land_Misc_Greenhouse` | 295 |
| 6 | `Land_Misc_Polytunnel` | 162 |
| 7 | `Land_Misc_Toilet_Mobile` | 121 |
| 8 | `Land_Misc_DeerStand2` | 120 |
| 9 | `Land_Misc_FeedShack` | 117 |
| 10 | `Land_Misc_DeerStand1` | 106 |
| 11 | `Land_Misc_Well_Pump_Blue` | 59 |
| 12 | `Land_Misc_TrailRoof_Small` | 40 |
| 13 | `Land_Misc_TrailRoof_Big` | 20 |
| 14 | `Land_Misc_Well_Pump_Yellow` | 20 |

### Дома — 2254 записей, 29 classnames

#### Дом 1W — 1507 записей, 17 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1W11` | 156 |
| 2 | `Land_House_1W03` | 141 |
| 3 | `Land_House_1W04` | 134 |
| 4 | `Land_House_1W06` | 126 |
| 5 | `Land_House_1W02` | 122 |
| 6 | `Land_House_1W01` | 118 |
| 7 | `Land_House_1W07` | 111 |
| 8 | `Land_House_1W10` | 76 |
| 9 | `Land_House_1W10_Brown` | 73 |
| 10 | `Land_House_1W05` | 68 |
| 11 | `Land_House_1W05_Yellow` | 66 |
| 12 | `Land_House_1W08` | 65 |
| 13 | `Land_House_1W09` | 65 |
| 14 | `Land_House_1W09_Yellow` | 65 |
| 15 | `Land_House_1W08_Brown` | 64 |
| 16 | `Land_House_1W12` | 29 |
| 17 | `Land_House_1W12_Brown` | 28 |

#### Дом 2W — 406 записей, 6 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2W01` | 136 |
| 2 | `Land_House_2W02` | 121 |
| 3 | `Land_House_2W03_Brown` | 40 |
| 4 | `Land_House_2W03` | 39 |
| 5 | `Land_House_2W04` | 35 |
| 6 | `Land_House_2W04_Yellow` | 35 |

#### Дом 2B — 239 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2B01` | 122 |
| 2 | `Land_House_2B04` | 48 |
| 3 | `Land_House_2B03` | 43 |
| 4 | `Land_House_2B02` | 26 |

#### Пабы — 102 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1B01_Pub` | 68 |
| 2 | `Land_Village_Pub` | 34 |

### Городские здания — 863 записей, 30 classnames

#### HouseBlock 1F — 273 записей, 5 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HouseBlock_1F1` | 73 |
| 2 | `Land_HouseBlock_1F3` | 70 |
| 3 | `Land_HouseBlock_1F2` | 59 |
| 4 | `Land_HouseBlock_1F4` | 48 |
| 5 | `Land_HouseBlock_1F_Corner` | 23 |

#### HouseBlock 2F — 326 записей, 10 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HouseBlock_2F_Corner` | 56 |
| 2 | `Land_HouseBlock_2F5` | 41 |
| 3 | `Land_HouseBlock_2F4` | 38 |
| 4 | `Land_HouseBlock_2F2` | 37 |
| 5 | `Land_HouseBlock_2F1` | 36 |
| 6 | `Land_HouseBlock_2F6` | 35 |
| 7 | `Land_HouseBlock_2F8` | 25 |
| 8 | `Land_HouseBlock_2F3` | 21 |
| 9 | `Land_HouseBlock_2F7` | 19 |
| 10 | `Land_HouseBlock_2F9` | 18 |

#### HouseBlock 3F — 66 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HouseBlock_3F1` | 23 |
| 2 | `Land_HouseBlock_3F2` | 20 |
| 3 | `Land_HouseBlock_3F_Corner1` | 12 |
| 4 | `Land_HouseBlock_3F_Corner2` | 11 |

#### HouseBlock 5F — 2 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_HouseBlock_5F` | 2 |

#### Больницы — 6 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Hospital` | 6 |

#### Полицейские участки — 7 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_PoliceStation` | 7 |

#### Школы — 5 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_School` | 5 |

#### Пожарные части — 6 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_FireStation` | 6 |

#### Магазины — 19 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Store` | 11 |
| 2 | `Land_City_Store_WithStairs` | 8 |

#### Киоски — 153 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_Stand_Grocery` | 45 |
| 2 | `Land_City_Stand_News2` | 45 |
| 3 | `Land_City_Stand_News1` | 34 |
| 4 | `Land_City_Stand_FastFood` | 29 |

### Многоквартирные дома — 170 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tenement_Small` | 132 |
| 2 | `Land_Tenement_Big` | 38 |

### Магазины — 29 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_store` | 29 |

### Медицинские здания — 31 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_HealthCare` | 17 |
| 2 | `Land_Medical_Tent_Big` | 9 |
| 3 | `Land_Medical_Tent_Shower` | 5 |

### Полицейские участки — 13 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_PoliceStation` | 13 |

### Пожарные части — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mil_FireStation` | 1 |

### Автостанции и остановки — 82 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_BusStop_City` | 51 |
| 2 | `Land_BusStation_wall_bench` | 23 |
| 3 | `Land_BusStation_building` | 4 |
| 4 | `Land_BusStop_Village2` | 4 |

## Промышленные объекты — 3073 записей, 77 classnames

### Контейнеры — 370 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Container_1Mo` | 131 |
| 2 | `Land_Container_1Bo` | 128 |
| 3 | `Land_Container_1Aoh` | 79 |
| 4 | `Land_Container_1Moh` | 32 |

### Амбары — 200 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Barn_Brick2` | 62 |
| 2 | `Land_Barn_Wood1` | 46 |
| 3 | `Land_Barn_Wood2` | 46 |
| 4 | `Land_Barn_Brick1` | 40 |
| 5 | `Land_Barn_Metal_Big` | 6 |

### Фермерские постройки — 204 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_Hopper` | 61 |
| 2 | `Land_Farm_CowshedB` | 45 |
| 3 | `Land_Farm_CowshedA` | 33 |
| 4 | `Land_Farm_CowshedC` | 33 |
| 5 | `Land_Farm_WaterTower_Small` | 24 |
| 6 | `Land_Farm_Watertower` | 8 |

### Цементный завод — 99 записей, 13 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_Hall2_Grey` | 17 |
| 2 | `Land_CementWorks_Hall1` | 14 |
| 3 | `Land_CementWorks_Hall2_Brick` | 12 |
| 4 | `Land_CementWorks_ExpeditionC` | 10 |
| 5 | `Land_CementWorks_ExpeditionA` | 8 |
| 6 | `Land_Cementworks_Conveyorhall` | 6 |
| 7 | `Land_CementWorks_ExpeditionB` | 6 |
| 8 | `Land_CementWorks_SiloBig1B` | 6 |
| 9 | `Land_CementWorks_MillC` | 5 |
| 10 | `Land_CementWorks_MillA` | 4 |
| 11 | `Land_CementWorks_MillB` | 4 |
| 12 | `Land_CementWorks_SiloBig1A` | 4 |
| 13 | `Land_CementWorks_RotFurnace` | 3 |

### Угольные предприятия — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CoalPlant_Main` | 1 |

### Фабрики — 17 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Factory_Lathes` | 9 |
| 2 | `Land_Factory_Small` | 8 |

### Мастерские и ремонт — 472 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Workshop1` | 144 |
| 2 | `Land_Workshop2` | 101 |
| 3 | `Land_Workshop4` | 84 |
| 4 | `Land_Workshop3` | 71 |
| 5 | `Land_Workshop5` | 47 |
| 6 | `Land_Repair_Center` | 25 |

### Гаражи — 392 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 162 |
| 2 | `Land_Garage_Small` | 156 |
| 3 | `Land_Garage_Row_Big` | 31 |
| 4 | `Land_Garage_Office` | 23 |
| 5 | `Land_Garage_Big` | 20 |

### Промышленные здания — 146 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Water_Station` | 76 |
| 2 | `Land_Guardhouse` | 70 |

### Стройки — 12 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Construction_Crane` | 6 |
| 2 | `Land_Construction_Building` | 5 |
| 3 | `Land_Construction_House2` | 1 |

### Сараи и навесы — 44 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_Closed` | 40 |
| 2 | `Land_Shed_Closed2` | 4 |

### Лесопилки — 39 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Sawmill_Illuminanttower` | 31 |
| 2 | `Land_Sawmill_Building` | 8 |

### Шахты — 5 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mine_Building` | 5 |

### Карьеры — 3 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Quarry_Main` | 3 |

### Энергетика — 652 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Power_Pole_Wood1_Lamp_Amp` | 235 |
| 2 | `Land_Power_Pole_Conc1_Amp` | 137 |
| 3 | `Land_Power_Pole_Wood1_Amp` | 126 |
| 4 | `Land_Power_Pole_Conc4_Lamp_Amp` | 72 |
| 5 | `Land_Power_Transformer_Build` | 50 |
| 6 | `Land_Power_Station` | 32 |

### Порты и причалы — 60 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Pier_Crane_A` | 23 |
| 2 | `Land_Pier_Crane_B` | 23 |
| 3 | `Land_Lighthouse` | 10 |
| 4 | `Land_Boathouse` | 4 |

### Резервуары — 119 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tank_Medium_Stairs` | 71 |
| 2 | `Land_Tank_Big` | 48 |

### Трубопроводы — 86 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerR` | 24 |
| 2 | `Land_Pipe_Big_CornerL` | 22 |
| 3 | `Land_Pipe_Big_Ground1` | 22 |
| 4 | `Land_Pipe_Big_Ground2` | 15 |
| 5 | `Land_Pipe_Big_BuildL` | 2 |
| 6 | `Land_Pipe_Big_BuildR` | 1 |

### Дымовые трубы — 26 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Brick` | 11 |
| 2 | `Land_Smokestack_Metal` | 11 |
| 3 | `Land_Smokestack_Big` | 3 |
| 4 | `Land_Smokestack_Medium` | 1 |

### Разное — 126 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Scaffolding` | 69 |
| 2 | `Land_Misc_Through_Static` | 57 |

## Военные объекты — 514 записей, 49 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 155 |
| 2 | `Land_Mil_CamoNet_Roof_east` | 72 |
| 3 | `Land_Mil_Guardhouse1` | 36 |
| 4 | `Land_Mil_AircraftShelter` | 19 |
| 5 | `Land_Mil_Barracks2` | 19 |
| 6 | `Land_Mil_Barracks4` | 16 |
| 7 | `Land_Mil_Fortified_Nest_Watchtower` | 14 |
| 8 | `Land_Mil_Barracks3` | 13 |
| 9 | `Land_Mil_Tent_Big1_1` | 10 |
| 10 | `Land_Mil_Tent_Big1_2` | 10 |
| 11 | `Land_Mil_Tent_Big1_3` | 9 |
| 12 | `Land_Mil_Tent_Big1_4` | 9 |
| 13 | `Land_Mil_Tent_Big1_5` | 9 |
| 14 | `Land_Mil_Tent_Big2_1` | 9 |
| 15 | `Land_Mil_Tent_Big2_5` | 8 |
| 16 | `Land_Mil_Tent_Big2_2` | 7 |
| 17 | `Land_Mil_Tent_Big2_3` | 7 |
| 18 | `Land_Mil_Tent_Big2_4` | 7 |
| 19 | `Land_Mil_Barracks_Round` | 6 |
| 20 | `Land_Mil_Barracks1` | 6 |
| 21 | `Land_Mil_Barracks5` | 6 |
| 22 | `Land_Mil_Guardhouse2` | 6 |
| 23 | `Land_Mil_GuardTower` | 6 |
| 24 | `Land_Mil_Tent_Big4` | 6 |
| 25 | `Land_Mil_Fortified_Nest_Small` | 5 |
| 26 | `Land_Mil_Tent_Big3` | 4 |
| 27 | `Land_Roadblock_WoodenCrate` | 4 |
| 28 | `Land_Tisy_Base_cooler` | 4 |
| 29 | `Land_Mil_GuardShed` | 3 |
| 30 | `Land_Tisy_Garages` | 3 |
| 31 | `Land_Tisy_RadarPlatform_Top` | 3 |
| 32 | `Land_Mil_Barracks6_Old` | 2 |
| 33 | `Land_Mil_ReinforcedTank1` | 2 |
| 34 | `Land_Mil_ReinforcedTank2` | 2 |
| 35 | `Land_Tisy_Barracks` | 2 |
| 36 | `Land_Tisy_KitchenRoom` | 2 |
| 37 | `Land_Airfield_Radar_Tall` | 1 |
| 38 | `Land_Airfield_ServiceHangar_L` | 1 |
| 39 | `Land_Airfield_ServiceHangar_R` | 1 |
| 40 | `Land_Mil_Airfield_HQ` | 1 |
| 41 | `Land_Mil_ATC_Big` | 1 |
| 42 | `Land_Mil_Barracks5_Basement` | 1 |
| 43 | `Land_Mil_Barracks6` | 1 |
| 44 | `Land_Mil_Radar_Mobile1` | 1 |
| 45 | `Land_Mil_Radar_Mobile2` | 1 |
| 46 | `Land_Tisy_Garages2` | 1 |
| 47 | `Land_Tisy_HQ` | 1 |
| 48 | `Land_Tisy_RadarB_Antenna` | 1 |
| 49 | `Land_Tisy_RadarB_Base` | 1 |

## Остовы — 2008 записей, 57 classnames

### Наземная техника — 1640 записей, 44 classnames

#### Грузовики — 162 записей, 8 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_wreck_truck01_aban1_green` | 35 |
| 2 | `Land_wreck_truck01_aban1_orange` | 28 |
| 3 | `Land_wreck_truck01_aban2_blue` | 26 |
| 4 | `Land_wreck_truck01_aban2_orange` | 23 |
| 5 | `Land_wreck_truck01_aban1_blue` | 19 |
| 6 | `Land_wreck_truck01_aban2_green` | 17 |
| 7 | `Land_wreck_truck01_aban1_firetruck` | 7 |
| 8 | `Land_wreck_truck01_aban2_firetruck` | 7 |

#### Седаны — 569 записей, 12 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_sed01_aban1_wine` | 71 |
| 2 | `Land_Wreck_sed01_aban1_white` | 68 |
| 3 | `Land_Wreck_sed01_aban2_black` | 64 |
| 4 | `Land_Wreck_sed01_aban2_white` | 63 |
| 5 | `Land_Wreck_sed01_aban2_wine` | 62 |
| 6 | `Land_Wreck_sed01_aban1_black` | 59 |
| 7 | `Land_Wreck_sed02_aban2_red` | 41 |
| 8 | `Land_Wreck_sed02_aban1_yellow` | 31 |
| 9 | `Land_Wreck_sed02_aban1_grey` | 30 |
| 10 | `Land_Wreck_sed02_aban1_red` | 30 |
| 11 | `Land_Wreck_sed02_aban2_grey` | 26 |
| 12 | `Land_Wreck_sed02_aban2_yellow` | 24 |

#### Внедорожники — 374 записей, 9 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 154 |
| 2 | `Land_Wreck_hb01_aban1_white` | 37 |
| 3 | `Land_Wreck_hb01_aban2_green` | 32 |
| 4 | `Land_Wreck_hb01_aban2_white` | 30 |
| 5 | `Land_Wreck_hb01_aban2_blue` | 26 |
| 6 | `Land_Wreck_hb01_aban1_green` | 25 |
| 7 | `Land_Wreck_offroad02_aban1` | 25 |
| 8 | `Land_Wreck_offroad02_aban2` | 24 |
| 9 | `Land_Wreck_hb01_aban1_blue` | 21 |

#### Хэтчбеки — 191 записей, 6 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban1_red` | 37 |
| 2 | `Land_Wreck_hb02_aban1_blue` | 33 |
| 3 | `Land_Wreck_hb02_aban2_blue` | 32 |
| 4 | `Land_Wreck_hb02_aban2_red` | 32 |
| 5 | `Land_Wreck_hb02_aban2_black` | 29 |
| 6 | `Land_Wreck_hb02_aban1_black` | 28 |

#### Прочая наземная техника — 344 записей, 9 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Ikarus` | 75 |
| 2 | `Land_Wreck_Tractor` | 49 |
| 3 | `Land_Wreck_Trailer_Closed` | 48 |
| 4 | `Land_Wreck_Caravan_WBrown` | 37 |
| 5 | `Land_Wreck_Caravan_MRust` | 33 |
| 6 | `Land_Wreck_Caravan_WGreen` | 31 |
| 7 | `Land_Wreck_Harverster` | 31 |
| 8 | `Land_Wreck_Caravan_MGreen` | 29 |
| 9 | `Land_Wreck_Harvester_head_trailer` | 11 |

### Авиация — 2 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_2` | 1 |
| 2 | `Land_Wreck_C130J_Cargo` | 1 |

### Суда и лодки — 258 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small1` | 109 |
| 2 | `Land_Boat_Small2` | 72 |
| 3 | `Land_Boat_Small3` | 72 |
| 4 | `Land_Ship_Big_BackA` | 1 |
| 5 | `Land_Ship_Big_BackB` | 1 |
| 6 | `Land_Ship_Big_Castle` | 1 |
| 7 | `Land_Ship_Big_FrontA` | 1 |
| 8 | `Land_Ship_Big_FrontB` | 1 |

### Железнодорожная техника — 108 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Train_Wagon_Box` | 92 |
| 2 | `Land_Train_742_Blue` | 15 |
| 3 | `Land_Train_742_Red` | 1 |

## Дороги и мосты — 2 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tunnel_Biathlon_Left` | 1 |
| 2 | `Land_Tunnel_Biathlon_Right` | 1 |

## Железная дорога — 36 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Rail_Warehouse_Small` | 18 |
| 2 | `Land_Rail_Station_Small` | 10 |
| 3 | `Land_Rail_Station_Big` | 8 |

## Стены и ограждения — 1607 записей, 27 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Знаки и указатели — 160 записей, 25 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Руины — 30 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Ruin_Chimney` | 30 |

## Специальные объекты — 727 записей, 60 classnames

### Замки и дворцы — 282 записей, 19 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Castle_Wall1_20_nolc` | 43 |
| 2 | `Land_Castle_Wall1_End1_nolc` | 32 |
| 3 | `Land_Castle_WallS_5_D_nolc` | 32 |
| 4 | `Land_Castle_Wall1_End2_nolc` | 27 |
| 5 | `Land_Castle_WallS_End_nolc` | 22 |
| 6 | `Land_Castle_Bastion_nolc` | 20 |
| 7 | `Land_Castle_WallS_10_nolc` | 19 |
| 8 | `Land_Castle_Stairs_nolc` | 12 |
| 9 | `Land_Castle_Wall2_30_nolc` | 10 |
| 10 | `Land_Castle_Wall2_End1_nolc` | 10 |
| 11 | `Land_Castle_Wall1_Corner2_nolc` | 9 |
| 12 | `Land_Castle_Donjon` | 8 |
| 13 | `Land_Castle_Bergfrit2` | 7 |
| 14 | `Land_Castle_Gate` | 7 |
| 15 | `Land_Castle_Wall2_End2_nolc` | 7 |
| 16 | `Land_Castle_Wall2_Corner1_nolc` | 6 |
| 17 | `Land_Castle_Wall1_20_Turn_nolc` | 4 |
| 18 | `Land_Castle_Wall2_Corner2_nolc` | 4 |
| 19 | `Land_Castle_Wall1_Corner1_nolc` | 3 |

### Церкви и часовни — 40 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Chapel` | 15 |
| 2 | `Land_Church1_Yellow` | 8 |
| 3 | `Land_Church3` | 7 |
| 4 | `Land_Church2_2` | 6 |
| 5 | `Land_Church2_1` | 4 |

### Памятники и статуи — 3 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 2 |
| 2 | `Land_Monument_mig21` | 1 |

### Аэродромы — 4 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Airfield_Small_Control` | 2 |
| 2 | `Land_Airfield_Small_Hangar` | 2 |

### Канатные дороги и подъёмники — 102 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Cableway_Cart` | 27 |
| 2 | `Land_Cableway_Cart2` | 27 |
| 3 | `Land_Cableway_Cart3` | 27 |
| 4 | `Land_Cableway_Tower` | 19 |
| 5 | `Land_Cableway_Base` | 2 |

### Лагеря и турбазы — 82 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Camp_House_white` | 30 |
| 2 | `Land_Camp_House_red` | 27 |
| 3 | `Land_Camp_House_brown` | 25 |

### Гостиницы и виллы — 2 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Hotel` | 1 |
| 2 | `Land_Hotel_Damaged` | 1 |

### Автозаправки — 116 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 97 |
| 2 | `Land_FuelStation_Build` | 19 |

### Тюрьмы — 3 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Prison_Main` | 1 |
| 2 | `Land_Prison_Side` | 1 |
| 3 | `Land_Prison_Wall_Large` | 1 |

### Радио- и телецентры — 61 записей, 11 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 37 |
| 2 | `Land_Tower_TC1` | 14 |
| 3 | `Land_Tower_TC3_Red` | 2 |
| 4 | `Land_Radio_building` | 1 |
| 5 | `Land_Radio_PanelBig` | 1 |
| 6 | `Land_Tower_TC2_Base` | 1 |
| 7 | `Land_Tower_TC2_Mid` | 1 |
| 8 | `Land_Tower_TC2_Top` | 1 |
| 9 | `Land_Tower_TC4_Base` | 1 |
| 10 | `Land_Tower_TC4_Mid` | 1 |
| 11 | `Land_Tower_TC4_Top` | 1 |

### Парки аттракционов — 32 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 11 |
| 2 | `Land_Lunapark_Carousel_Small` | 7 |
| 3 | `Land_Lunapark_Shooting_Gallery` | 7 |
| 4 | `Land_Lunapark_Carousel_Swan` | 3 |
| 5 | `Land_Lunapark_Autodrome` | 2 |
| 6 | `Land_Lunapark_Ferris_wheel` | 2 |

## Водные объекты — 1682 записей, 24 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Без категории — 9 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `ContaminatedArea_Static` | 9 |
