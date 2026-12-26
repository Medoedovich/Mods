# ChernarusPlus: классы карты без размещений CE

**6782 объектов building/house · 155 точных classnames · 11 категорий · 27 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

В этом списке только классы, найденные на карте и имеющие **ноль записей в захваченном `mapgrouppos.xml`**: `MapCount > 0`, `CECount = 0`. Это список для оценки возможных новых раскладок, а не утверждение об ошибке разработчиков. Классы, у которых отсутствует лишь часть размещений CE, в этот список не входят.

Наличие описания класса в `mapgroupproto.xml` и пригодность модели для лута этим фильтром не проверяются. Все группы сохранены, включая фонари, ворота и ручьи. Перед подготовкой раскладки осмотрите модель и проверьте существующий прототип. [Полное сравнение по классам](ce-comparison.csv) · [Координаты объектов без соответствующей позиции CE](map-without-ce.csv).

Файлы: [CSV по группам](classes-without-ce.csv), [итоги конечных групп](groups-without-ce.csv), [итоги категорий](categories-without-ce.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.no-ce.json).

[English version](REPORT-NO-CE.en.md).

Проверка: все 155 classnames распределены по одному разу, сумма количества до и после группировки — 6782. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/chernarusplus-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 5 | 1282 | 2 |
| Промышленные объекты | 20 | 952 | 7 |
| Военные объекты | 8 | 238 | 1 |
| Остовы | 6 | 294 | 3 |
| Дороги и мосты | 2 | 2 | 1 |
| Стены и ограждения | 27 | 1607 | 1 |
| Знаки и указатели | 25 | 160 | 1 |
| Руины | 1 | 30 | 1 |
| Специальные объекты | 36 | 526 | 8 |
| Водные объекты | 24 | 1682 | 1 |
| Без категории | 1 | 9 | 1 |

## Жилые здания — 1282 записей, 5 classnames

### Офисы — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Office_Municipal1` | 1 |

### Разное — 1281 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 505 |
| 2 | `Land_Lamp_City1_amp` | 352 |
| 3 | `Land_Misc_DogHouse` | 303 |
| 4 | `Land_Misc_Toilet_Mobile` | 121 |

## Промышленные объекты — 952 записей, 20 classnames

### Фермерские постройки — 93 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_Hopper` | 61 |
| 2 | `Land_Farm_WaterTower_Small` | 24 |
| 3 | `Land_Farm_Watertower` | 8 |

### Цементный завод — 16 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Cementworks_Conveyorhall` | 6 |
| 2 | `Land_CementWorks_SiloBig1B` | 6 |
| 3 | `Land_CementWorks_MillA` | 4 |

### Энергетика — 570 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Power_Pole_Wood1_Lamp_Amp` | 235 |
| 2 | `Land_Power_Pole_Conc1_Amp` | 137 |
| 3 | `Land_Power_Pole_Wood1_Amp` | 126 |
| 4 | `Land_Power_Pole_Conc4_Lamp_Amp` | 72 |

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

### Дымовые трубы — 11 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 11 |

### Разное — 57 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 57 |

## Военные объекты — 238 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 155 |
| 2 | `Land_Mil_CamoNet_Roof_east` | 72 |
| 3 | `Land_Roadblock_WoodenCrate` | 4 |
| 4 | `Land_Mil_ReinforcedTank1` | 2 |
| 5 | `Land_Mil_ReinforcedTank2` | 2 |
| 6 | `Land_Mil_Radar_Mobile1` | 1 |
| 7 | `Land_Mil_Radar_Mobile2` | 1 |
| 8 | `Land_Tisy_RadarB_Antenna` | 1 |

## Остовы — 294 записей, 6 classnames

### Наземная техника — 293 записей, 5 classnames

#### Внедорожники — 154 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 154 |

#### Прочая наземная техника — 139 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 49 |
| 2 | `Land_Wreck_Trailer_Closed` | 48 |
| 3 | `Land_Wreck_Harverster` | 31 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 11 |

### Авиация — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_C130J_2` | 1 |

## Дороги и мосты — 2 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Tunnel_Biathlon_Left` | 1 |
| 2 | `Land_Tunnel_Biathlon_Right` | 1 |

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

## Специальные объекты — 526 записей, 36 classnames

### Замки и дворцы — 256 записей, 16 classnames


| Место в группе | Точный classname | Объектов Building/House |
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

### Церкви и часовни — 4 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Church2_1` | 4 |

### Памятники и статуи — 3 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Monument_T34` | 2 |
| 2 | `Land_Monument_mig21` | 1 |

### Канатные дороги и подъёмники — 102 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Cableway_Cart` | 27 |
| 2 | `Land_Cableway_Cart2` | 27 |
| 3 | `Land_Cableway_Cart3` | 27 |
| 4 | `Land_Cableway_Tower` | 19 |
| 5 | `Land_Cableway_Base` | 2 |

### Автозаправки — 97 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed` | 97 |

### Тюрьмы — 1 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Prison_Wall_Large` | 1 |

### Радио- и телецентры — 45 записей, 8 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 37 |
| 2 | `Land_Tower_TC3_Red` | 2 |
| 3 | `Land_Radio_PanelBig` | 1 |
| 4 | `Land_Tower_TC2_Mid` | 1 |
| 5 | `Land_Tower_TC2_Top` | 1 |
| 6 | `Land_Tower_TC4_Base` | 1 |
| 7 | `Land_Tower_TC4_Mid` | 1 |
| 8 | `Land_Tower_TC4_Top` | 1 |

### Парки аттракционов — 18 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 11 |
| 2 | `Land_Lunapark_Carousel_Small` | 7 |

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
