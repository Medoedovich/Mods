# Livonia: объекты карты по группам редактора

**8526 объектов building/house · 333 точных classnames · 10 категорий · 51 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

Именованные служебные объекты, создаваемые скриптами, исключены по [опубликованной политике](../../catalog/scan-exclusions.json). Все оставшиеся экземпляры совпали в двух сетках; сырые количества, контрольные суммы и [исключённые экземпляры](scan-exclusions.csv) сохранены в основном аудите. Совпадение сырых данных без фильтра при этом не заявляется.

Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.json).

Проверка: все 333 classnames распределены по одному разу, сумма количества до и после группировки — 8526. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/enoch-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 66 | 3553 | 14 |
| Промышленные объекты | 61 | 1445 | 17 |
| Военные объекты | 40 | 417 | 1 |
| Подземные объекты | 31 | 108 | 1 |
| Остовы | 49 | 1442 | 6 |
| Железная дорога | 3 | 12 | 1 |
| Стены и ограждения | 22 | 783 | 1 |
| Руины | 23 | 438 | 1 |
| Специальные объекты | 37 | 320 | 8 |
| Без категории | 1 | 8 | 1 |

## Жилые здания — 3553 записей, 66 classnames

### Сараи — 939 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_W1` | 231 |
| 2 | `Land_Shed_W3` | 213 |
| 3 | `Land_Shed_W2` | 212 |
| 4 | `Land_Shed_W6` | 185 |
| 5 | `Land_Shed_W4` | 98 |

### Разное — 1388 записей, 15 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 507 |
| 2 | `Land_Lamp_City1_amp` | 335 |
| 3 | `Land_Misc_Toilet_Dry` | 120 |
| 4 | `Land_Misc_Greenhouse` | 115 |
| 5 | `Land_Misc_FeedShack` | 75 |
| 6 | `Land_Misc_DeerStand1` | 68 |
| 7 | `Land_Misc_DeerStand2` | 51 |
| 8 | `Land_Misc_Well_Pump_Yellow` | 35 |
| 9 | `Land_Misc_Toilet_Mobile` | 21 |
| 10 | `Land_Misc_Table_Market_Spawn` | 15 |
| 11 | `Land_Misc_Polytunnel` | 11 |
| 12 | `Land_Misc_Table_Large_Spawn` | 11 |
| 13 | `Land_Misc_DogHouse` | 10 |
| 14 | `Land_Misc_TrailRoof_Small` | 8 |
| 15 | `Land_Misc_TrailRoof_Big` | 6 |

### Дома — 1010 записей, 30 classnames

#### Дом 1W — 750 записей, 18 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1W03` | 85 |
| 2 | `Land_House_1W04` | 83 |
| 3 | `Land_House_1W11` | 75 |
| 4 | `Land_House_1W13_Dam` | 52 |
| 5 | `Land_House_1W01` | 46 |
| 6 | `Land_House_1W06` | 41 |
| 7 | `Land_House_1W02` | 40 |
| 8 | `Land_House_1W09` | 38 |
| 9 | `Land_House_1W09_Yellow` | 37 |
| 10 | `Land_House_1W10` | 36 |
| 11 | `Land_House_1W07` | 35 |
| 12 | `Land_House_1W10_Brown` | 34 |
| 13 | `Land_House_1W08_Brown` | 32 |
| 14 | `Land_House_1W05` | 30 |
| 15 | `Land_House_1W08` | 29 |
| 16 | `Land_House_1W05_Yellow` | 28 |
| 17 | `Land_House_1W12` | 16 |
| 18 | `Land_House_1W12_Brown` | 13 |

#### Дом 2W — 120 записей, 6 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2W01` | 50 |
| 2 | `Land_House_2W02` | 28 |
| 3 | `Land_House_2W03` | 11 |
| 4 | `Land_House_2W03_Brown` | 11 |
| 5 | `Land_House_2W04` | 11 |
| 6 | `Land_House_2W04_Yellow` | 9 |

#### Дом 2B — 115 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_2B04` | 36 |
| 2 | `Land_House_2B01` | 35 |
| 3 | `Land_House_2B03` | 25 |
| 4 | `Land_House_2B02` | 19 |

#### Пабы — 25 записей, 2 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_House_1B01_Pub` | 21 |
| 2 | `Land_Village_Pub` | 4 |

### Городские здания — 4 записей, 2 classnames

#### Полицейские участки — 1 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_PoliceStation_Enoch` | 1 |

#### Пожарные части — 3 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_City_FireStation` | 3 |

### Многоквартирные дома — 24 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tenement_Small` | 24 |

### Магазины — 14 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_Store_Enoch` | 14 |

### Медицинские здания — 33 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Medical_Tent_Big` | 13 |
| 2 | `Land_Village_HealthCare_Enoch` | 12 |
| 3 | `Land_Medical_Tent_Shower` | 8 |

### Полицейские участки — 8 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Village_PoliceStation_Enoch` | 8 |

### Автостанции и остановки — 54 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_BusStop_Village2` | 54 |

### Трущобы — 79 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Slum_House1` | 16 |
| 2 | `Land_Slum_House2` | 15 |
| 3 | `Land_Slum_House3` | 15 |
| 4 | `Land_Slum_House4` | 14 |
| 5 | `Land_Slum_House7` | 8 |
| 6 | `Land_Slum_House5` | 6 |
| 7 | `Land_Slum_House6` | 5 |

## Промышленные объекты — 1445 записей, 61 classnames

### Контейнеры — 130 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Container_1Mo` | 53 |
| 2 | `Land_Container_1Bo` | 35 |
| 3 | `Land_Container_1Aoh` | 23 |
| 4 | `Land_Container_1Moh` | 19 |

### Амбары — 129 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Barn_Brick2` | 47 |
| 2 | `Land_Barn_Wood2` | 44 |
| 3 | `Land_Barn_Wood1` | 28 |
| 4 | `Land_Barn_Metal_Big_Grey` | 10 |

### Фермерские постройки — 113 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_Hopper2` | 30 |
| 2 | `Land_Farm_CowshedB` | 28 |
| 3 | `Land_Farm_CowshedA` | 24 |
| 4 | `Land_Farm_CowshedC` | 24 |
| 5 | `Land_Farm_Watertower` | 7 |

### Цементный завод — 16 записей, 7 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_Hall2_Grey` | 6 |
| 2 | `Land_CementWorks_Hall2_Brick` | 4 |
| 3 | `Land_CementWorks_SiloBig1B` | 2 |
| 4 | `Land_CementWorks_ExpeditionA` | 1 |
| 5 | `Land_CementWorks_ExpeditionB` | 1 |
| 6 | `Land_CementWorks_ExpeditionC` | 1 |
| 7 | `Land_CementWorks_SiloBig1A` | 1 |

### Угольные предприятия — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CoalPlant_Main` | 2 |

### Фабрики — 10 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Factory_Lathes` | 10 |

### Мастерские и ремонт — 381 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Workshop2` | 102 |
| 2 | `Land_Workshop1` | 89 |
| 3 | `Land_Workshop3` | 64 |
| 4 | `Land_Workshop4` | 63 |
| 5 | `Land_Workshop5` | 60 |
| 6 | `Land_Workshop_FuelStation` | 3 |

### Гаражи — 118 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Row_Small` | 79 |
| 2 | `Land_Garage_Row_Big` | 17 |
| 3 | `Land_Garage_Office` | 15 |
| 4 | `Land_Garage_Medium` | 4 |
| 5 | `Land_Garage_Tall` | 3 |

### Промышленные здания — 32 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Water_Station` | 27 |
| 2 | `Land_Guardhouse` | 5 |

### Стройки — 12 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Construction_House1` | 8 |
| 2 | `Land_Construction_House2` | 4 |

### Сараи и навесы — 99 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Shed_Closed2` | 37 |
| 2 | `Land_Shed_Closed_Small2` | 22 |
| 3 | `Land_Shed_Closed_Small1` | 21 |
| 4 | `Land_Shed_Closed` | 19 |

### Лесопилки — 12 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Sawmill_Building` | 7 |
| 2 | `Land_Sawmill_Illuminanttower` | 5 |

### Шахты — 4 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mine_Building` | 4 |

### Энергетика — 148 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Power_VHV_Tower` | 69 |
| 2 | `Land_DieselPowerPlant_Tank_Small` | 41 |
| 3 | `Land_Power_Transformer_Build` | 11 |
| 4 | `Land_DieselPowerPlant_Tank_Big` | 9 |
| 5 | `Land_Power_Station` | 9 |
| 6 | `Land_Power_VHV_Tower_Corner` | 6 |
| 7 | `Land_DieselPowerPlant_Building` | 2 |
| 8 | `Land_WindPowerPlant_Grey` | 1 |

### Трубопроводы — 29 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerR` | 10 |
| 2 | `Land_Pipe_Big_CornerL` | 7 |
| 3 | `Land_Pipe_Big_Ground1` | 7 |
| 4 | `Land_Pipe_Big_Ground2` | 5 |

### Дымовые трубы — 13 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |
| 2 | `Land_Smokestack_Big` | 3 |
| 3 | `Land_Smokestack_Medium` | 3 |
| 4 | `Land_Smokestack_Brick` | 1 |

### Разное — 197 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 197 |

## Военные объекты — 417 записей, 40 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Roadblock_WoodenCrate` | 47 |
| 2 | `Land_Mil_Tower_Small` | 46 |
| 3 | `Land_Roadblock_Table` | 46 |
| 4 | `Land_Mil_Guardhouse1` | 27 |
| 5 | `Land_Mil_CamoNet_Roof_east` | 21 |
| 6 | `Land_Bunker2_Double` | 19 |
| 7 | `Land_Mil_Barracks3` | 17 |
| 8 | `Land_Mil_Barracks2` | 16 |
| 9 | `Land_Mil_GuardHouse3` | 13 |
| 10 | `Land_Mil_GuardTower` | 13 |
| 11 | `Land_Mil_Airfield_HQ` | 12 |
| 12 | `Land_Mil_GuardBox_Green` | 11 |
| 13 | `Land_Mil_Barracks5` | 10 |
| 14 | `Land_Mil_GuardBox_Smooth` | 10 |
| 15 | `Land_Mil_Tent_Big4` | 10 |
| 16 | `Land_Mil_Barracks1` | 9 |
| 17 | `Land_Bunker1_Left` | 8 |
| 18 | `Land_Mil_GuardBox_Brown` | 8 |
| 19 | `Land_Mil_GuardShed` | 8 |
| 20 | `Land_Mil_Barracks4` | 7 |
| 21 | `Land_Mil_Fortified_Nest_Watchtower` | 7 |
| 22 | `Land_Bunker1_Double` | 6 |
| 23 | `Land_Bunker1_Right` | 6 |
| 24 | `Land_Tisy_KitchenRoom` | 5 |
| 25 | `Land_Mil_Barracks6` | 4 |
| 26 | `Land_Mil_Barracks6_Old` | 4 |
| 27 | `Land_Mil_ControlTower` | 4 |
| 28 | `Land_Tisy_Base_cooler` | 4 |
| 29 | `Land_Mil_Radar_Mobile1` | 3 |
| 30 | `Land_Mil_Tent_Big2_1` | 3 |
| 31 | `Land_Bunker2_Right` | 2 |
| 32 | `Land_Mil_Tent_Big2_2` | 2 |
| 33 | `Land_Mil_Tent_Big3` | 2 |
| 34 | `Land_Airfield_ServiceHangar_L` | 1 |
| 35 | `Land_Airfield_ServiceHangar_R` | 1 |
| 36 | `Land_Bunker2_Left` | 1 |
| 37 | `Land_Mil_ATC_Small` | 1 |
| 38 | `Land_Mil_Fortified_Nest_Small` | 1 |
| 39 | `Land_Tisy_RadarB_Antenna` | 1 |
| 40 | `Land_Tisy_RadarB_Base` | 1 |

## Подземные объекты — 108 записей, 31 classnames


| Место в группе | Точный classname | Объектов Building/House |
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
| 16 | `Land_Underground_Entrance` | 1 |
| 17 | `Land_Underground_Floor_Comms` | 1 |
| 18 | `Land_Underground_Floor_Crew` | 1 |
| 19 | `Land_Underground_Stairs_Exit` | 1 |
| 20 | `Land_Underground_Storage_Ammo` | 1 |
| 21 | `Land_Underground_Storage_Ammo2` | 1 |
| 22 | `Land_Underground_Storage_Barracks` | 1 |
| 23 | `Land_Underground_Storage_Big` | 1 |
| 24 | `Land_Underground_Storage_Hospital` | 1 |
| 25 | `Land_Underground_Storage_Laboratory` | 1 |
| 26 | `Land_Underground_Storage_POX` | 1 |
| 27 | `Land_Underground_Storage_POX2` | 1 |
| 28 | `Land_Underground_Storage_Prison` | 1 |
| 29 | `Land_Underground_Storage_Workshop` | 1 |
| 30 | `Land_Underground_WaterMaintenance` | 1 |
| 31 | `Land_Underground_WaterReservoir` | 1 |

## Остовы — 1442 записей, 49 classnames

### Наземная техника — 1368 записей, 45 classnames

#### Грузовики — 218 записей, 10 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_V3S` | 43 |
| 2 | `Land_wreck_truck01_aban1_green` | 29 |
| 3 | `Land_wreck_truck01_aban2_blue` | 28 |
| 4 | `Land_wreck_truck01_aban2_green` | 28 |
| 5 | `Land_wreck_truck01_aban2_orange` | 28 |
| 6 | `Land_wreck_truck01_aban1_orange` | 26 |
| 7 | `Land_wreck_truck01_aban1_blue` | 22 |
| 8 | `Land_Wreck_Mining_HaulTruck` | 8 |
| 9 | `Land_wreck_truck01_aban1_firetruck` | 3 |
| 10 | `Land_wreck_truck01_aban2_firetruck` | 3 |

#### Седаны — 372 записей, 12 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_sed02_aban1_yellow` | 37 |
| 2 | `Land_Wreck_sed02_aban2_grey` | 37 |
| 3 | `Land_Wreck_sed02_aban1_grey` | 35 |
| 4 | `Land_Wreck_sed02_aban2_yellow` | 32 |
| 5 | `Land_Wreck_sed01_aban1_black` | 31 |
| 6 | `Land_Wreck_sed01_aban1_white` | 31 |
| 7 | `Land_Wreck_sed02_aban1_red` | 30 |
| 8 | `Land_Wreck_sed01_aban2_black` | 29 |
| 9 | `Land_Wreck_sed02_aban2_red` | 29 |
| 10 | `Land_Wreck_sed01_aban1_wine` | 27 |
| 11 | `Land_Wreck_sed01_aban2_white` | 27 |
| 12 | `Land_Wreck_sed01_aban2_wine` | 27 |

#### Внедорожники — 301 записей, 9 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 71 |
| 2 | `Land_Wreck_hb01_aban1_white` | 40 |
| 3 | `Land_Wreck_hb01_aban1_blue` | 32 |
| 4 | `Land_Wreck_hb01_aban2_green` | 28 |
| 5 | `Land_Wreck_hb01_aban2_blue` | 27 |
| 6 | `Land_Wreck_hb01_aban1_green` | 26 |
| 7 | `Land_Wreck_hb01_aban2_white` | 26 |
| 8 | `Land_Wreck_offroad02_aban1` | 26 |
| 9 | `Land_Wreck_offroad02_aban2` | 25 |

#### Хэтчбеки — 161 записей, 6 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_hb02_aban1_red` | 31 |
| 2 | `Land_Wreck_hb02_aban1_blue` | 30 |
| 3 | `Land_Wreck_hb02_aban2_black` | 29 |
| 4 | `Land_Wreck_hb02_aban2_red` | 25 |
| 5 | `Land_Wreck_hb02_aban1_black` | 24 |
| 6 | `Land_Wreck_hb02_aban2_blue` | 22 |

#### Прочая наземная техника — 316 записей, 8 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 81 |
| 2 | `Land_Wreck_Caravan_MRust` | 61 |
| 3 | `Land_Wreck_Caravan_WGreen` | 57 |
| 4 | `Land_Wreck_Harverster` | 53 |
| 5 | `Land_Wreck_Trailer_Closed` | 46 |
| 6 | `Land_Wreck_Harvester_head_trailer` | 13 |
| 7 | `Land_Wreck_Ikarus` | 3 |
| 8 | `Land_Wreck_Mining_Excavator` | 2 |

### Суда и лодки — 74 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small1` | 25 |
| 2 | `Land_Boat_Small2` | 24 |
| 3 | `Land_Boat_Small3` | 21 |
| 4 | `Land_Boat_Small4` | 4 |

## Железная дорога — 12 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Rail_Warehouse_Small` | 7 |
| 2 | `Land_Rail_Station_Small` | 4 |
| 3 | `Land_Rail_Station_Big` | 1 |

## Стены и ограждения — 783 записей, 22 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Руины — 438 записей, 23 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Ruin_HouseBig1_Half` | 65 |
| 2 | `Land_Ruin_HouseBig3_Half` | 62 |
| 3 | `Land_Ruin_Chimney` | 51 |
| 4 | `Land_Ruin_HouseSmall1_Half` | 42 |
| 5 | `Land_Ruin_HouseBig2_Half` | 40 |
| 6 | `Land_Ruin_HouseSmall2` | 40 |
| 7 | `Land_Ruin_HouseSmall1` | 31 |
| 8 | `Land_Ruin_HouseBig1` | 30 |
| 9 | `Land_Ruin_HouseBig2` | 26 |
| 10 | `Land_Ruin_HouseBig3` | 18 |
| 11 | `Land_Ruin_House_2B01` | 11 |
| 12 | `Land_Ruin_Chapel2_White` | 4 |
| 13 | `Land_Ruin_Chapel2_Yellow` | 3 |
| 14 | `Land_Ruin_Church2` | 3 |
| 15 | `Land_Ruin_Slum_House3` | 3 |
| 16 | `Land_Ruin_Slum_House4` | 2 |
| 17 | `Land_Ruin_Highway_Pillar1_Garage` | 1 |
| 18 | `Land_Ruin_House_1W04` | 1 |
| 19 | `Land_Ruin_House_1W08` | 1 |
| 20 | `Land_Ruin_House_2B02` | 1 |
| 21 | `Land_Ruin_Shed_Closed2` | 1 |
| 22 | `Land_Ruin_Slum_House2` | 1 |
| 23 | `Land_Ruin_Smokestack_Metal` | 1 |

## Специальные объекты — 320 записей, 37 classnames

### Замки и дворцы — 15 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Castle_Wall2_End1_nolc` | 4 |
| 2 | `Land_Castle_Wall2_End2_nolc` | 3 |
| 3 | `Land_Castle_Bastion_nolc` | 2 |
| 4 | `Land_Castle_Wall1_Corner1_nolc` | 2 |
| 5 | `Land_Castle_Bastion2` | 1 |
| 6 | `Land_Castle_Bergfrit2` | 1 |
| 7 | `Land_Castle_Stairs_nolc` | 1 |
| 8 | `Land_Castle_Wall1_Corner2_nolc` | 1 |

### Церкви и часовни — 30 записей, 10 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Chapel2_White` | 11 |
| 2 | `Land_Chapel2_Yellow` | 8 |
| 3 | `Land_Chapel2_Yellow_Dam` | 2 |
| 4 | `Land_Church1_Yellow` | 2 |
| 5 | `Land_Church4_Yellow_Dam` | 2 |
| 6 | `Land_Chapel2_White_Dam` | 1 |
| 7 | `Land_Church4_Dam` | 1 |
| 8 | `Land_Church4_Lightblue` | 1 |
| 9 | `Land_Church4_Red` | 1 |
| 10 | `Land_Church4_White` | 1 |

### Кладбища и кресты — 84 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Calvary1` | 84 |

### Лагеря и турбазы — 60 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Camp_House_brown` | 47 |
| 2 | `Land_Camp_House_white` | 13 |

### Автозаправки — 40 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Enoch` | 26 |
| 2 | `Land_FuelStation_Feed` | 8 |
| 3 | `Land_FuelStation_Build_Enoch` | 5 |
| 4 | `Land_FuelStation_Build` | 1 |

### Тюрьмы — 3 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Prison_Main` | 1 |
| 2 | `Land_Prison_Side` | 1 |
| 3 | `Land_Prison_Wall_Large` | 1 |

### Радио- и телецентры — 21 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 16 |
| 2 | `Land_Tower_TC6` | 3 |
| 3 | `Land_Tower_TC5` | 2 |

### Парки аттракционов — 67 записей, 6 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 28 |
| 2 | `Land_Lunapark_Carousel_Small` | 14 |
| 3 | `Land_Lunapark_Shooting_Gallery` | 13 |
| 4 | `Land_Lunapark_Carousel_Swan` | 5 |
| 5 | `Land_Lunapark_Ferris_wheel` | 4 |
| 6 | `Land_Lunapark_Autodrome` | 3 |

## Без категории — 8 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `ContaminatedArea_Static` | 8 |
