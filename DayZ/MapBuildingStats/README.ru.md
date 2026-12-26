# Map Building Stats

Отдельный проект Medoedovich для статистики CE на ChernarusPlus, Livonia, Sakhal и Nasdara. Независимый обход карты и сравнение с CE пока поддерживают ChernarusPlus. [English](README.md).

## Готовые отчёты

- [Частотность CE по группам](reports/ce-chernarusplus/REPORT-GROUPED.ru.md): **11 679 записей, 269 точных classnames**, 60 групп.
- [Livonia / Enoch](reports/ce-enoch/REPORT-GROUPED.en.md): **5753 записи, 240 classnames**, 46 групп.
- [Sakhal](reports/ce-sakhal/REPORT-GROUPED.en.md): **8332 записи, 304 classnames**, 53 группы.
- [Nasdara](reports/ce-nasdara/REPORT-GROUPED.en.md): **13 937 записей, 312 classnames**, 55 групп.
- [Общий английский указатель отчётов и CSV](reports/README.md) — удобная ссылка для обсуждений.
- [Независимый обход и сравнение с CE](reports/map-chernarusplus/REPORT.ru.md): **18 461 объект Building/House, 424 класса**.
- [Объекты карты по группам редактора](reports/map-chernarusplus/REPORT-GROUPED.ru.md): 12 категорий, 70 конечных групп.
- [Сравнение по классам](reports/map-chernarusplus/ce-comparison.csv), [координаты объектов без CE](reports/map-chernarusplus/map-without-ce.csv), [безымянные модели](reports/map-chernarusplus/unnamed-structures.csv).
- [Отдельно классы без размещений CE, по группам](reports/map-chernarusplus/REPORT-NO-CE.ru.md): **155 классов, 6782 объекта**; [English](reports/map-chernarusplus/REPORT-NO-CE.en.md), [CSV](reports/map-chernarusplus/classes-without-ce.csv).

Два прохода по всей площади ChernarusPlus, с ячейками 512 и 384 м и обратным порядком обхода, дали одинаковый набор класса, модели и координат с сохранением повторов. Проверено в DayZDiag **1.30.164484.93**, 26 декабря 2026 года.

**Все 11 679 позиций CE нашли соответствие того же класса в пределах 1 м. Для всех 269 классов CE количество экземпляров также совпало.** Частичных пропусков среди зарегистрированных классов в этом обходе не выявлено. Ещё 6782 объекта, 155 классов, целиком не зарегистрированы в CE.

Это проверка согласованности, а не доказательство, что разработчики учли каждое здание для лута. Семейство Building/House включает фонари, ворота, опоры и элементы ручьёв; отсутствие CE-записи может быть намеренным. Ещё 317 947 безымянных объектов базовых `DZ/structures` посчитаны отдельно по моделям. Им не назначаются предполагаемые classnames. Не возвращаемые API объекты и внутренние прокси не входят в доказанный охват.

## Группы как в редакторе

Дерево повторяет Proxy Placement Tool: категория → подкатегория → семейство → точный classname, с теми же русскими названиями и порядком папок. Например: `Жилые здания → Дома → Дом 1W`, `Остовы → Наземная техника → Седаны`. Внутри конечной группы классы идут по убыванию количества. Цветовые и повреждённые варианты не объединяются.

Правила, порядок папок, локализация и 43 проверочных примера включены в `catalog/`. Для обычной работы исходники или установка редактора не нужны. Снимки `inputs/<world>-catalog-groups.json` хранят соответствие классов и моделей каждой карты. Для группировки читаются пути моделей, а для количества — входной XML либо независимый обход. Список `CfgVehicles` не используется как источник количества.

## Пересчитать CE без игры

Требуется PowerShell 7. Из папки проекта:

```powershell
.\tools\New-CEReport.ps1
.\tools\New-CEReport.ps1 -World enoch
.\tools\New-CEReport.ps1 -World sakhal
.\tools\New-CEReport.ps1 -World nasdara
```

Параметр `-World` выбирает входной XML, снимок групп, каталог отчёта и ссылку на источник; по умолчанию используется `chernarusplus`. Для каждой карты создаются русская и английская версии. Другой файл выбранной карты: `-InputFile 'X:\mission\mapgrouppos.xml'`. Другой каталог: `-OutputDirectory`. Скрипт не загружает файлы из сети и не запускает игру. Если для входного класса нет группы в снимке, группировка остановится с указанием класса.

## Независимый подсчёт без PBO

Нужен установленный DayZDiag. Перед запуском сохраните и закройте другую игровую сцену: скрипт никогда не закрывает существующий клиент сам.

```powershell
.\tools\Start-Scan.ps1 -GameDirectory 'D:\SteamLibrary\steamapps\common\DayZ'
```

Создаются распакованная миссия `runs/<время>/collect.chernarusplus`, отдельный профиль и хранилище. Дополнительные моды не подключаются. CE не запускается, здания и лут не создаются. Путь запуска записывается в `last-launch.json`. Опция `-PrepareOnly` только готовит файлы.

После `Status: COMPLETE` в обоих `profiles/MapBuildingStats/pass*/scan.json`:

```powershell
.\tools\New-Report.ps1
```

Получатся `buildings.csv`, `ce-comparison.csv`, `map-without-ce.csv`, `ce-unmatched.csv`, `unnamed-structures.csv` и `validation.json`. Название `buildings.csv` обозначает широкое семейство движка Building/House. Координаты всех объектов остаются в профиле запуска, `instances.csv`; опубликованы только координаты расхождений.

Также формируется отдельный список классов, для которых `MapCount > 0`, `CECount = 0`, с группами редактора, числом экземпляров и CSV. Для пересборки только этого списка без повторного обхода: `tools/New-GroupedCEReport.ps1 -Dataset MAP -WithoutCE`; английская версия — добавить `-Language English`. Фильтр не проверяет наличие прототипа в mapgroupproto.xml или пригодность поверхности для лута.

Для группировки нового обхода по его актуальным путям моделей:

```powershell
$launch = Get-Content .\last-launch.json -Raw | ConvertFrom-Json
.\tools\Update-CatalogGroups.ps1 -NativeScanFile (Join-Path $launch.Profiles 'MapBuildingStats\pass1\scan.json')
.\tools\New-GroupedCEReport.ps1 -ReportDirectory (Join-Path $launch.Runtime 'reports') -Dataset MAP
```

Альтернативный источник путей моделей для обновления снимка — извлечённые конфиги: `Update-CatalogGroups.ps1 -ConfigRoot 'X:\DayZModding\DZ'`. Для Чернаруси нужны также общие классы из `structures_bliss`. Правила редактора адаптируются в памяти и проверяются на 43 примерах. Неоднозначные определения классов не подменяются догадками.

## Мод

`src/mbs/config.cpp` регистрирует отдельный мод и модуль Mission. `MBSMission.c` запускает сборщик на ChernarusPlus; другие миры отклоняются. Распакованная миссия использует тот же `MBSScan.c`. Runtime не зависит от Proxy Placement Tool.

```powershell
.\tools\Build.ps1
# Только если нужен PBO:
.\tools\Build.ps1 -Pack -Tools 'D:\SteamLibrary\steamapps\common\DayZ Tools'
```

По умолчанию готовится исходный пакет без упаковки. В первой публикации нет готового PBO или Workshop-релиза; нативно проверен распакованный сборщик. На обычном сервере в обход могут попасть объекты миссии и других модов — для штатной статистики используйте чистую тестовую миссию.

Успешная миссия автоматически не закрывается. Для короткой ручной проверки откройте отчёты, проверьте сортировку знакомых классов и итоги сопоставления; при необходимости перейдите к координатам из CSV. Журналы, профили и локальные пути в Git не публикуются.

## Лицензия

[ADPL-SA](LICENSE.md). Исходные данные CE и игровые ресурсы — Bohemia Interactive. Сборщик, правила группировки и отчёты — Medoedovich. Игровые модели, текстуры и бинарные файлы карты не распространяются. Проект не является официальным продуктом Bohemia Interactive.
