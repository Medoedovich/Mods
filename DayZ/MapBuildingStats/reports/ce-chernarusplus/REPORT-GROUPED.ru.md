# ChernarusPlus: частотность CE по группам редактора

**11679 записей ce · 269 точных classnames · 6 категорий · 60 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — только `mapgrouppos.xml`. Охват — зарегистрированные статические группы CE. Это не полный подсчёт всех зданий карты. Некоторые группы включают остовы, контейнеры, теплицы и другие лут-объекты; состав сохранён, как в редакторе.

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](classnames.csv), [проверка группировки](grouping-source.json).

Проверка: все 269 classnames распределены по одному разу, сумма количества до и после группировки — 11679. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/chernarusplus-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Записей CE | Групп |
|---|---:|---:|---:|
| Жилые здания | 93 | 7331 | 23 |
| Промышленные объекты | 57 | 2121 | 18 |
| Военные объекты | 41 | 276 | 1 |
| Остовы | 51 | 1714 | 8 |
| Железная дорога | 3 | 36 | 1 |
| Специальные объекты | 24 | 201 | 9 |

## Жилые здания — 7331 записей, 93 classnames

### Сараи — 2493 записей, 9 classnames


| Место в группе | Точный classname | Записей CE |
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

### Офисы — 17 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Office2` | 9 |
| 2 | `Land_Office1` | 7 |
| 3 | `Land_Office_Municipal2` | 1 |

### Разное — 1378 записей, 10 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Misc_Toilet_Dry` | 439 |
| 2 | `Land_Misc_Greenhouse` | 295 |
| 3 | `Land_Misc_Polytunnel` | 162 |
| 4 | `Land_Misc_DeerStand2` | 120 |
| 5 | `Land_Misc_FeedShack` | 117 |
| 6 | `Land_Misc_DeerStand1` | 106 |
| 7 | `Land_Misc_Well_Pump_Blue` | 59 |
| 8 | `Land_Misc_TrailRoof_Small` | 40 |
| 9 | `Land_Misc_TrailRoof_Big` | 20 |
| 10 | `Land_Misc_Well_Pump_Yellow` | 20 |

### Дома — 2254 записей, 29 classnames

#### Дом 1W — 1507 записей, 17 classnames

| Место в группе | Точный classname | Записей CE |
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

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_House_2W01` | 136 |
| 2 | `Land_House_2W02` | 121 |
| 3 | `Land_House_2W03_Brown` | 40 |
| 4 | `Land_House_2W03` | 39 |
| 5 | `Land_House_2W04` | 35 |
| 6 | `Land_House_2W04_Yellow` | 35 |

#### Дом 2B — 239 записей, 4 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_House_2B01` | 122 |
| 2 | `Land_House_2B04` | 48 |
| 3 | `Land_House_2B03` | 43 |
| 4 | `Land_House_2B02` | 26 |

#### Пабы — 102 записей, 2 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_House_1B01_Pub` | 68 |
| 2 | `Land_Village_Pub` | 34 |

### Городские здания — 863 записей, 30 classnames

#### HouseBlock 1F — 273 записей, 5 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_HouseBlock_1F1` | 73 |
| 2 | `Land_HouseBlock_1F3` | 70 |
| 3 | `Land_HouseBlock_1F2` | 59 |
| 4 | `Land_HouseBlock_1F4` | 48 |
| 5 | `Land_HouseBlock_1F_Corner` | 23 |

#### HouseBlock 2F — 326 записей, 10 classnames

| Место в группе | Точный classname | Записей CE |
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

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_HouseBlock_3F1` | 23 |
| 2 | `Land_HouseBlock_3F2` | 20 |
| 3 | `Land_HouseBlock_3F_Corner1` | 12 |
| 4 | `Land_HouseBlock_3F_Corner2` | 11 |

#### HouseBlock 5F — 2 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_HouseBlock_5F` | 2 |

#### Больницы — 6 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Hospital` | 6 |

#### Полицейские участки — 7 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_PoliceStation` | 7 |

#### Школы — 5 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_School` | 5 |

#### Пожарные части — 6 записей, 1 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_FireStation` | 6 |

#### Магазины — 19 записей, 2 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Store` | 11 |
| 2 | `Land_City_Store_WithStairs` | 8 |

#### Киоски — 153 записей, 4 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_City_Stand_Grocery` | 45 |
| 2 | `Land_City_Stand_News2` | 45 |
| 3 | `Land_City_Stand_News1` | 34 |
| 4 | `Land_City_Stand_FastFood` | 29 |

### Многоквартирные дома — 170 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Tenement_Small` | 132 |
| 2 | `Land_Tenement_Big` | 38 |

### Магазины — 29 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Village_store` | 29 |

### Медицинские здания — 31 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Village_HealthCare` | 17 |
| 2 | `Land_Medical_Tent_Big` | 9 |
| 3 | `Land_Medical_Tent_Shower` | 5 |

### Полицейские участки — 13 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Village_PoliceStation` | 13 |

### Пожарные части — 1 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Mil_FireStation` | 1 |

### Автостанции и остановки — 82 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_BusStop_City` | 51 |
| 2 | `Land_BusStation_wall_bench` | 23 |
| 3 | `Land_BusStation_building` | 4 |
| 4 | `Land_BusStop_Village2` | 4 |

## Промышленные объекты — 2121 записей, 57 classnames

### Контейнеры — 370 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Container_1Mo` | 131 |
| 2 | `Land_Container_1Bo` | 128 |
| 3 | `Land_Container_1Aoh` | 79 |
| 4 | `Land_Container_1Moh` | 32 |

### Амбары — 200 записей, 5 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Barn_Brick2` | 62 |
| 2 | `Land_Barn_Wood1` | 46 |
| 3 | `Land_Barn_Wood2` | 46 |
| 4 | `Land_Barn_Brick1` | 40 |
| 5 | `Land_Barn_Metal_Big` | 6 |

### Фермерские постройки — 111 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Farm_CowshedB` | 45 |
| 2 | `Land_Farm_CowshedA` | 33 |
| 3 | `Land_Farm_CowshedC` | 33 |

### Цементный завод — 83 записей, 10 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_CementWorks_Hall2_Grey` | 17 |
| 2 | `Land_CementWorks_Hall1` | 14 |
| 3 | `Land_CementWorks_Hall2_Brick` | 12 |
| 4 | `Land_CementWorks_ExpeditionC` | 10 |
| 5 | `Land_CementWorks_ExpeditionA` | 8 |
| 6 | `Land_CementWorks_ExpeditionB` | 6 |
| 7 | `Land_CementWorks_MillC` | 5 |
| 8 | `Land_CementWorks_MillB` | 4 |
| 9 | `Land_CementWorks_SiloBig1A` | 4 |
| 10 | `Land_CementWorks_RotFurnace` | 3 |

### Угольные предприятия — 1 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_CoalPlant_Main` | 1 |

### Фабрики — 17 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Factory_Lathes` | 9 |
| 2 | `Land_Factory_Small` | 8 |

### Мастерские и ремонт — 472 записей, 6 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Workshop1` | 144 |
| 2 | `Land_Workshop2` | 101 |
| 3 | `Land_Workshop4` | 84 |
| 4 | `Land_Workshop3` | 71 |
| 5 | `Land_Workshop5` | 47 |
| 6 | `Land_Repair_Center` | 25 |

### Гаражи — 392 записей, 5 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 162 |
| 2 | `Land_Garage_Small` | 156 |
| 3 | `Land_Garage_Row_Big` | 31 |
| 4 | `Land_Garage_Office` | 23 |
| 5 | `Land_Garage_Big` | 20 |

### Промышленные здания — 146 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Water_Station` | 76 |
| 2 | `Land_Guardhouse` | 70 |

### Стройки — 12 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Construction_Crane` | 6 |
| 2 | `Land_Construction_Building` | 5 |
| 3 | `Land_Construction_House2` | 1 |

### Сараи и навесы — 44 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Shed_Closed` | 40 |
| 2 | `Land_Shed_Closed2` | 4 |

### Лесопилки — 39 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Sawmill_Illuminanttower` | 31 |
| 2 | `Land_Sawmill_Building` | 8 |

### Шахты — 5 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Mine_Building` | 5 |

### Карьеры — 3 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Quarry_Main` | 3 |

### Энергетика — 82 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Power_Transformer_Build` | 50 |
| 2 | `Land_Power_Station` | 32 |

### Порты и причалы — 60 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Pier_Crane_A` | 23 |
| 2 | `Land_Pier_Crane_B` | 23 |
| 3 | `Land_Lighthouse` | 10 |
| 4 | `Land_Boathouse` | 4 |

### Дымовые трубы — 15 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Smokestack_Brick` | 11 |
| 2 | `Land_Smokestack_Big` | 3 |
| 3 | `Land_Smokestack_Medium` | 1 |

### Разное — 69 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Misc_Scaffolding` | 69 |

## Военные объекты — 276 записей, 41 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Mil_Guardhouse1` | 36 |
| 2 | `Land_Mil_AircraftShelter` | 19 |
| 3 | `Land_Mil_Barracks2` | 19 |
| 4 | `Land_Mil_Barracks4` | 16 |
| 5 | `Land_Mil_Fortified_Nest_Watchtower` | 14 |
| 6 | `Land_Mil_Barracks3` | 13 |
| 7 | `Land_Mil_Tent_Big1_1` | 10 |
| 8 | `Land_Mil_Tent_Big1_2` | 10 |
| 9 | `Land_Mil_Tent_Big1_3` | 9 |
| 10 | `Land_Mil_Tent_Big1_4` | 9 |
| 11 | `Land_Mil_Tent_Big1_5` | 9 |
| 12 | `Land_Mil_Tent_Big2_1` | 9 |
| 13 | `Land_Mil_Tent_Big2_5` | 8 |
| 14 | `Land_Mil_Tent_Big2_2` | 7 |
| 15 | `Land_Mil_Tent_Big2_3` | 7 |
| 16 | `Land_Mil_Tent_Big2_4` | 7 |
| 17 | `Land_Mil_Barracks_Round` | 6 |
| 18 | `Land_Mil_Barracks1` | 6 |
| 19 | `Land_Mil_Barracks5` | 6 |
| 20 | `Land_Mil_Guardhouse2` | 6 |
| 21 | `Land_Mil_GuardTower` | 6 |
| 22 | `Land_Mil_Tent_Big4` | 6 |
| 23 | `Land_Mil_Fortified_Nest_Small` | 5 |
| 24 | `Land_Mil_Tent_Big3` | 4 |
| 25 | `Land_Tisy_Base_cooler` | 4 |
| 26 | `Land_Mil_GuardShed` | 3 |
| 27 | `Land_Tisy_Garages` | 3 |
| 28 | `Land_Tisy_RadarPlatform_Top` | 3 |
| 29 | `Land_Mil_Barracks6_Old` | 2 |
| 30 | `Land_Tisy_Barracks` | 2 |
| 31 | `Land_Tisy_KitchenRoom` | 2 |
| 32 | `Land_Airfield_Radar_Tall` | 1 |
| 33 | `Land_Airfield_ServiceHangar_L` | 1 |
| 34 | `Land_Airfield_ServiceHangar_R` | 1 |
| 35 | `Land_Mil_Airfield_HQ` | 1 |
| 36 | `Land_Mil_ATC_Big` | 1 |
| 37 | `Land_Mil_Barracks5_Basement` | 1 |
| 38 | `Land_Mil_Barracks6` | 1 |
| 39 | `Land_Tisy_Garages2` | 1 |
| 40 | `Land_Tisy_HQ` | 1 |
| 41 | `Land_Tisy_RadarB_Base` | 1 |

## Остовы — 1714 записей, 51 classnames

### Наземная техника — 1347 записей, 39 classnames

#### Грузовики — 162 записей, 8 classnames

| Место в группе | Точный classname | Записей CE |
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

| Место в группе | Точный classname | Записей CE |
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

#### Внедорожники — 220 записей, 8 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_hb01_aban1_white` | 37 |
| 2 | `Land_Wreck_hb01_aban2_green` | 32 |
| 3 | `Land_Wreck_hb01_aban2_white` | 30 |
| 4 | `Land_Wreck_hb01_aban2_blue` | 26 |
| 5 | `Land_Wreck_hb01_aban1_green` | 25 |
| 6 | `Land_Wreck_offroad02_aban1` | 25 |
| 7 | `Land_Wreck_offroad02_aban2` | 24 |
| 8 | `Land_Wreck_hb01_aban1_blue` | 21 |

#### Хэтчбеки — 191 записей, 6 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban1_red` | 37 |
| 2 | `Land_Wreck_hb02_aban1_blue` | 33 |
| 3 | `Land_Wreck_hb02_aban2_blue` | 32 |
| 4 | `Land_Wreck_hb02_aban2_red` | 32 |
| 5 | `Land_Wreck_hb02_aban2_black` | 29 |
| 6 | `Land_Wreck_hb02_aban1_black` | 28 |

#### Прочая наземная техника — 205 записей, 5 classnames

| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_Ikarus` | 75 |
| 2 | `Land_Wreck_Caravan_WBrown` | 37 |
| 3 | `Land_Wreck_Caravan_MRust` | 33 |
| 4 | `Land_Wreck_Caravan_WGreen` | 31 |
| 5 | `Land_Wreck_Caravan_MGreen` | 29 |

### Авиация — 1 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_Cargo` | 1 |

### Суда и лодки — 258 записей, 8 classnames


| Место в группе | Точный classname | Записей CE |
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


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Train_Wagon_Box` | 92 |
| 2 | `Land_Train_742_Blue` | 15 |
| 3 | `Land_Train_742_Red` | 1 |

## Железная дорога — 36 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Rail_Warehouse_Small` | 18 |
| 2 | `Land_Rail_Station_Small` | 10 |
| 3 | `Land_Rail_Station_Big` | 8 |

## Специальные объекты — 201 записей, 24 classnames

### Замки и дворцы — 26 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Castle_Stairs_nolc` | 12 |
| 2 | `Land_Castle_Bergfrit2` | 7 |
| 3 | `Land_Castle_Gate` | 7 |

### Церкви и часовни — 36 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Chapel` | 15 |
| 2 | `Land_Church1_Yellow` | 8 |
| 3 | `Land_Church3` | 7 |
| 4 | `Land_Church2_2` | 6 |

### Аэродромы — 4 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Airfield_Small_Control` | 2 |
| 2 | `Land_Airfield_Small_Hangar` | 2 |

### Лагеря и турбазы — 82 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Camp_House_white` | 30 |
| 2 | `Land_Camp_House_red` | 27 |
| 3 | `Land_Camp_House_brown` | 25 |

### Гостиницы и виллы — 2 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Hotel` | 1 |
| 2 | `Land_Hotel_Damaged` | 1 |

### Автозаправки — 19 записей, 1 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_FuelStation_Build` | 19 |

### Тюрьмы — 2 записей, 2 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Prison_Main` | 1 |
| 2 | `Land_Prison_Side` | 1 |

### Радио- и телецентры — 16 записей, 3 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Tower_TC1` | 14 |
| 2 | `Land_Radio_building` | 1 |
| 3 | `Land_Tower_TC2_Base` | 1 |

### Парки аттракционов — 14 записей, 4 classnames


| Место в группе | Точный classname | Записей CE |
|---:|---|---:|
| 1 | `Land_Lunapark_Shooting_Gallery` | 7 |
| 2 | `Land_Lunapark_Carousel_Swan` | 3 |
| 3 | `Land_Lunapark_Autodrome` | 2 |
| 4 | `Land_Lunapark_Ferris_wheel` | 2 |
