# Sakhal: классы карты без размещений CE

**3032 объектов building/house · 137 точных classnames · 9 категорий · 26 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

В этом списке только классы, найденные на карте и имеющие **ноль записей в захваченном `mapgrouppos.xml`**: `MapCount > 0`, `CECount = 0`. Это список для оценки возможных новых раскладок, а не утверждение об ошибке разработчиков. Классы, у которых отсутствует лишь часть размещений CE, в этот список не входят.

Наличие описания класса в `mapgroupproto.xml` и пригодность модели для лута этим фильтром не проверяются. Все группы сохранены, включая фонари, ворота и ручьи. Перед подготовкой раскладки осмотрите модель и проверьте существующий прототип. [Полное сравнение по классам](ce-comparison.csv) · [Координаты объектов без соответствующей позиции CE](map-without-ce.csv).

Файлы: [CSV по группам](classes-without-ce.csv), [итоги конечных групп](groups-without-ce.csv), [итоги категорий](categories-without-ce.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.no-ce.json).

[English version](REPORT-NO-CE.en.md).

Проверка: все 137 classnames распределены по одному разу, сумма количества до и после группировки — 3032. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/sakhal-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 9 | 444 | 1 |
| Промышленные объекты | 41 | 585 | 10 |
| Военные объекты | 10 | 189 | 1 |
| Остовы | 15 | 389 | 5 |
| Стены и ограждения | 36 | 996 | 1 |
| Знаки и указатели | 6 | 39 | 1 |
| Руины | 11 | 292 | 1 |
| Специальные объекты | 8 | 48 | 5 |
| Без категории | 1 | 50 | 1 |

## Жилые здания — 444 записей, 9 classnames

### Разное — 444 записей, 9 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Промышленные объекты — 585 записей, 41 classnames

### Фермерские постройки — 6 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_WaterTower_Small` | 4 |
| 2 | `Land_Farm_Hopper` | 2 |

### Цементный завод — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_MillA` | 1 |

### Гаражи — 7 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 7 |

### Энергетика — 25 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Geoplant_Well_Round` | 10 |
| 2 | `Land_Geoplant_Well_Edgy` | 9 |
| 3 | `Land_Geoplant_MainHall_Left` | 1 |
| 4 | `Land_Geoplant_MainHall_Right` | 1 |
| 5 | `Land_Geoplant_MaintenanceHall_Corridor` | 1 |
| 6 | `Land_Geoplant_OpenTank` | 1 |
| 7 | `Land_Geoplant_PowerHall_Corridor` | 1 |
| 8 | `Land_Geoplant_PowerHall_Pole` | 1 |

### Порты и причалы — 255 записей, 11 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

### Дымовые трубы — 6 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |

### Разное — 116 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static_Frozen` | 69 |
| 2 | `Land_Misc_Through_Trailer_Frozen` | 47 |

## Военные объекты — 189 записей, 10 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

## Остовы — 389 записей, 15 classnames

### Наземная техника — 248 записей, 6 classnames

#### Грузовики — 19 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_V3S` | 19 |

#### Внедорожники — 69 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 69 |

#### Прочая наземная техника — 160 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Trailer_Closed` | 84 |
| 2 | `Land_Wreck_Tractor` | 69 |
| 3 | `Land_Wreck_Harverster` | 5 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 2 |

### Авиация — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Static_An2` | 2 |

### Суда и лодки — 139 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small8_Blue` | 50 |
| 2 | `Land_Boat_Small8_Red` | 44 |
| 3 | `Land_Boat_Small4` | 16 |
| 4 | `Land_Boat_Small5` | 14 |
| 5 | `Land_Boat_Small6` | 9 |
| 6 | `Land_Submarine_Back` | 2 |
| 7 | `Land_Submarine_Front` | 2 |
| 8 | `Land_Submarine_Middle` | 2 |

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

## Руины — 292 записей, 11 classnames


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
| 9 | `Land_Ruin_Shed_Closed2` | 5 |
| 10 | `Land_Ruin_House_1W06` | 4 |
| 11 | `Land_Ruin_House_1W01` | 2 |

## Специальные объекты — 48 записей, 8 classnames

### Церкви и часовни — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Church2_1` | 1 |

### Автозаправки — 28 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 28 |

### Радио- и телецентры — 4 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tower_TC3_Grey` | 2 |
| 2 | `Land_Radio_PanelBig` | 1 |
| 3 | `Land_Tower_TC3_Red` | 1 |

### Парки аттракционов — 13 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 10 |
| 2 | `Land_Lunapark_Carousel_Small` | 3 |

### Научные объекты — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_MobileLaboratory_Ruin` | 2 |

## Без категории — 50 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `EffectArea` | 50 |
