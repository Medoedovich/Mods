# Анализ из основного Workbench

## Проверка 04.12.2026

Часть команд можно выполнять из Resource Manager без World Editor. Команда чтения каталога ИИ переведена на общий `WorkbenchPlugin` и зарегистрирована для обоих модулей. Существующий вход из World Editor сохранён.

В основном окне Workbench: `Plugins → [ME] Conflict Analyzer → Diagnostics → Read ambient AI catalog`. Результат выводится в журнал. Это каталог типов фоновых групп FIA, а не отчёт о точках появления ИИ в мире.

Для автоматического запуска используйте параметры из [инструкции запуска](STARTUP_ANALYSIS.md), заменив часть от `-wbModule` на:

```text
-wbModule=ResourceManager -run -exitAfterInit -plugin=ME_CA_AICatalogProbe
```

Параметры `-ME_CA_World` и `-ME_CA_LogJson` этой команде не нужны.

## Результат

На установленной версии **1.9.0.42** процесс 9548 завершился штатно. Журнал `logs_2026-12-04_13-23-18/console.log` содержит BEGIN, 9 ENTRY и COMPLETE|9 без ERROR каталога и ошибок компиляции. У всех девяти записей успешны чтения полей (последний флаг ENTRY равен 1). Запуск выполнен только с ResourceManager; в журнале нет WorldEditor и CreateEntities. Интерактивное нажатие команды меню отдельно не проверялось.

## Граница переноса

Широкая диагностика и производные отчёты используют `WorldEditor.GetApi()`, `GetEditorEntity`, subscene, `SourceToEntity` и высоту поверхности. Resource Manager не предоставляет эквивалентного обхода загруженной сцены. Простая смена регистрации меню не переносит эти зависимости.

Чтение конфигов и prefab через `Resource.Load` / BaseContainer доступно без загрузки сцены, что подтверждено каталогом ИИ. Полный анализ мира без World Editor потребует отдельного обхода ресурсов мира, слоёв и наследования с проверкой координат и полноты; это не реализовано и невозможным не объявляется.

- [Bohemia: Workbench Plugin](https://community.bistudio.com/wiki/Arma_Reforger:Workbench_Plugin).
- [Bohemia: BaseContainerTools](https://community.bistudio.com/wikidata/external-data/arma-reforger/EnfusionScriptAPIPublic/interfaceBaseContainerTools.html).

## Проба мира и слоя — 04.12.2026

Добавлена команда Inspect world resource access в ResourceManager. Проверенный процесс 5612 (logs_2026-12-04_13-29-08) завершился на 1.9.0.42: Resource.Load вернул недоступный ресурс для worlds/MP/CTI_Campaign_HQC_Eden.ent, предполагаемого CTI_Campaign_HQC_Eden_Layers/default.layer и worlds/Eden/Eden.ent; COMPLETE присутствует. Недоступность не доказывает отсутствие файлов или правильность предполагаемого пути слоя.

Предварительная попытка FileIO (процесс 16532) и отдельная попытка BaseContainerTools.LoadContainer (13088) не вернулись за 30 секунд; тестовые процессы закрыты. Ожидание разрешения FileIO — гипотеза, интерфейс не наблюдался. Эти попытки не считаются подтверждением недоступности API.

Обход мира, сравнение координат и полноты не реализованы. Следующая проверка — интерактивный доступ FileIO к исходному миру, затем определение реальных слоёв и родительского мира. До неё новый снимок не создаётся, полный перенос остаётся открытым.
