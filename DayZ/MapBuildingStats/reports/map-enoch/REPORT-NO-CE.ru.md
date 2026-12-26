# Livonia: классы карты без размещений CE

**2773 объектов building/house · 93 точных classnames · 9 категорий · 22 конечных групп.**

Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.

Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).

Именованные служебные объекты, создаваемые скриптами, исключены по [опубликованной политике](../../catalog/scan-exclusions.json). Все оставшиеся экземпляры совпали в двух сетках; сырые количества, контрольные суммы и [исключённые экземпляры](scan-exclusions.csv) сохранены в основном аудите. Совпадение сырых данных без фильтра при этом не заявляется.

В этом списке только классы, найденные на карте и имеющие **ноль записей в захваченном `mapgrouppos.xml`**: `MapCount > 0`, `CECount = 0`. Это список для оценки возможных новых раскладок, а не утверждение об ошибке разработчиков. Классы, у которых отсутствует лишь часть размещений CE, в этот список не входят.

Наличие описания класса в `mapgroupproto.xml` и пригодность модели для лута этим фильтром не проверяются. Все группы сохранены, включая фонари, ворота и ручьи. Перед подготовкой раскладки осмотрите модель и проверьте существующий прототип. [Полное сравнение по классам](ce-comparison.csv) · [Координаты объектов без соответствующей позиции CE](map-without-ce.csv).

Файлы: [CSV по группам](classes-without-ce.csv), [итоги конечных групп](groups-without-ce.csv), [итоги категорий](categories-without-ce.csv), [общий рейтинг](buildings.csv), [проверка группировки](grouping-source.no-ce.json).

[English version](REPORT-NO-CE.en.md).

Проверка: все 93 classnames распределены по одному разу, сумма количества до и после группировки — 2773. Синтаксический адаптер правил проверен на 43 существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/enoch-catalog-groups.json`.

## Итоги по категориям

| Категория | Classnames | Объектов Building/House | Групп |
|---|---:|---:|---:|
| Жилые здания | 4 | 873 | 1 |
| Промышленные объекты | 12 | 321 | 7 |
| Военные объекты | 4 | 71 | 1 |
| Подземные объекты | 18 | 95 | 1 |
| Остовы | 7 | 311 | 4 |
| Стены и ограждения | 22 | 783 | 1 |
| Руины | 14 | 123 | 1 |
| Специальные объекты | 11 | 188 | 5 |
| Без категории | 1 | 8 | 1 |

## Жилые здания — 873 записей, 4 classnames

### Разное — 873 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_misc_chickenCoop` | 507 |
| 2 | `Land_Lamp_City1_amp` | 335 |
| 3 | `Land_Misc_Toilet_Mobile` | 21 |
| 4 | `Land_Misc_DogHouse` | 10 |

## Промышленные объекты — 321 записей, 12 classnames

### Фермерские постройки — 7 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Farm_Watertower` | 7 |

### Цементный завод — 2 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_CementWorks_SiloBig1B` | 2 |

### Гаражи — 4 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Garage_Medium` | 4 |

### Энергетика — 76 записей, 3 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Power_VHV_Tower` | 69 |
| 2 | `Land_Power_VHV_Tower_Corner` | 6 |
| 3 | `Land_WindPowerPlant_Grey` | 1 |

### Трубопроводы — 29 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Pipe_Big_CornerR` | 10 |
| 2 | `Land_Pipe_Big_CornerL` | 7 |
| 3 | `Land_Pipe_Big_Ground1` | 7 |
| 4 | `Land_Pipe_Big_Ground2` | 5 |

### Дымовые трубы — 6 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Smokestack_Metal` | 6 |

### Разное — 197 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Through_Static` | 197 |

## Военные объекты — 71 записей, 4 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Mil_Tower_Small` | 46 |
| 2 | `Land_Mil_CamoNet_Roof_east` | 21 |
| 3 | `Land_Mil_Radar_Mobile1` | 3 |
| 4 | `Land_Tisy_RadarB_Antenna` | 1 |

## Подземные объекты — 95 записей, 18 classnames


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
| 16 | `Land_Underground_Stairs_Exit` | 1 |
| 17 | `Land_Underground_Storage_Big` | 1 |
| 18 | `Land_Underground_WaterReservoir` | 1 |

## Остовы — 311 записей, 7 classnames

### Наземная техника — 307 записей, 6 classnames

#### Грузовики — 43 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_V3S` | 43 |

#### Внедорожники — 71 записей, 1 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Uaz` | 71 |

#### Прочая наземная техника — 193 записей, 4 classnames

| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Wreck_Tractor` | 81 |
| 2 | `Land_Wreck_Harverster` | 53 |
| 3 | `Land_Wreck_Trailer_Closed` | 46 |
| 4 | `Land_Wreck_Harvester_head_trailer` | 13 |

### Суда и лодки — 4 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Boat_Small4` | 4 |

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

## Руины — 123 записей, 14 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Ruin_Chimney` | 51 |
| 2 | `Land_Ruin_HouseSmall1_Half` | 42 |
| 3 | `Land_Ruin_House_2B01` | 11 |
| 4 | `Land_Ruin_Chapel2_White` | 4 |
| 5 | `Land_Ruin_Chapel2_Yellow` | 3 |
| 6 | `Land_Ruin_Slum_House3` | 3 |
| 7 | `Land_Ruin_Slum_House4` | 2 |
| 8 | `Land_Ruin_Highway_Pillar1_Garage` | 1 |
| 9 | `Land_Ruin_House_1W04` | 1 |
| 10 | `Land_Ruin_House_1W08` | 1 |
| 11 | `Land_Ruin_House_2B02` | 1 |
| 12 | `Land_Ruin_Shed_Closed2` | 1 |
| 13 | `Land_Ruin_Slum_House2` | 1 |
| 14 | `Land_Ruin_Smokestack_Metal` | 1 |

## Специальные объекты — 188 записей, 11 classnames

### Замки и дворцы — 12 записей, 5 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Castle_Wall2_End1_nolc` | 4 |
| 2 | `Land_Castle_Wall2_End2_nolc` | 3 |
| 3 | `Land_Castle_Bastion_nolc` | 2 |
| 4 | `Land_Castle_Wall1_Corner1_nolc` | 2 |
| 5 | `Land_Castle_Wall1_Corner2_nolc` | 1 |

### Кладбища и кресты — 84 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Misc_Calvary1` | 84 |

### Автозаправки — 34 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_FuelStation_Feed_Enoch` | 26 |
| 2 | `Land_FuelStation_Feed` | 8 |

### Радио- и телецентры — 16 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Radio_PanelPAS` | 16 |

### Парки аттракционов — 42 записей, 2 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `Land_Lunapark_Bumper_Car` | 28 |
| 2 | `Land_Lunapark_Carousel_Small` | 14 |

## Без категории — 8 записей, 1 classnames


| Место в группе | Точный classname | Объектов Building/House |
|---:|---|---:|
| 1 | `ContaminatedArea_Static` | 8 |
