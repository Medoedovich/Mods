# Standard anchor loot filter (unreleased)

Во вкладке **«Предметы»** включи **«Штатный лут опоры»** под поиском. Дерево сохранит привычные категории, но оставит только кандидатов по штатным CE-правилам установленной опоры и её карты. При замене опоры список обновится; отключение переключателя вернёт полный каталог. Поиск по названию и classname работает внутри выбранного фильтра. Уже размещённые вещи остаются на сцене.

В Test Range нет исходной зоны карты с конкретным Tier, поэтому используются обычные Tier1–Tier4 вместе. Фильтр помогает выбирать подходящий ассортимент, но итоговый баланс также зависит от настроек целевой миссии и количества новых точек.

In **Items**, enable **Standard anchor loot** below the search field. The existing map/category tree and localized-name/classname search now show only vanilla CE candidates for the current anchor. Turn the checkbox off to restore the complete catalog. The option starts off, survives tab changes and updates when the anchor or its source map changes. It never removes placed items or changes the Objects catalog.

The filter reads the selected source map's installed `ce/mapgroupproto.xml` and `ce/db/types.xml`. With a known map, it does not borrow rules from another map. For a legacy project without a source map, it uses the first installed prototype found, following the existing reference-map order. Data is cached for the editor session; restart after updating game files.

Candidates require positive `nominal`, an explicit category, and compatible category/usage/tag restrictions in at least one enabled container with points. Restrictions from different containers are never combined. Crafted and dynamic-event-only (`deloot`) entries are excluded. Test Range does not provide the source location's tier, so the filter uses the union of ordinary **Tier1–Tier4**, excluding Unique-only pools. Missing category metadata is not interpreted as confirmed compatibility.

Missing anchors, unavailable XML, unknown prototypes or unsupported user-defined aliases produce a localized empty-state message. The bundled points-only snapshot is insufficient for this filter and is never substituted for complete rules.

These are candidates for the building type, not a reconstruction of actual spawned loot or a guarantee of balance. Final results still depend on the target mission's overrides, location tier, CE settings, dimensions and quantity limits. Use the existing standard-point volume overlay when placing new dispatch proxies and test the exported XML in the target mission.

## Сохранение проекта (в разработке)

- **Ctrl+S** открывает окно сохранения нового проекта. Если опора уже установлена, поле имени заполняется её classname; имя можно изменить.
- После сохранения или открытия проекта **Ctrl+S** записывает текущее состояние в тот же JSON без повторного выбора имени. Последняя корректная версия остаётся в `.json.bak`.
- Кнопка сохранения на панели по-прежнему открывает окно, позволяя выбрать другое имя. Сохранение в существующий файл через это окно требует подтверждения.
- Вводимое значение координаты/угла завершается перед сохранением. Открытые диалоги и режим персонажа блокируют сочетание; удержание клавиш не создаёт повторных записей.

Файлы находятся в `$profile:ProxyPlacement/Projects/<имя>.json`. Для просмотра используй папку профиля того запуска DayZ, в котором работаешь.

## Project saving (unreleased)

**Ctrl+S** opens Save for a new project and suggests the placed anchor's classname. After saving or opening a named project, it updates that project's JSON directly, preserving the previous version as `.json.bak`. Numeric edits finish before capture. The toolbar Save button still opens the dialog for choosing another name and confirms filename collisions. Modal dialogs and character mode block the shortcut; holding it does not repeatedly save.

## Validation

Russian unpacked missions passed **376 catalog assertions** and **349 workflow/state assertions** (244 workflow + 105 state checks). The latter suites use the same source fingerprint and retain complete assertions while staying within the loose native compiler's static-memory limit. Workflow terrain membership is read from JSON generated from the same 606-entry map table; addon sources retain the original table.

The installed Chernarus `Land_Shed_M3` prototype produced **66 ordinary Tier1–Tier4 candidates**. Checks cover positive/negative item eligibility, fragmented metadata, independent container restrictions, tier conflicts, missing anchors and data, search, tab switching and restoration of the complete catalog. Save checks cover anchor-based names, focused numeric edits in the actual JSON, backups, overwrite confirmation, staged loading and unsaved change protection. [Machine-readable results](anchor-loot-validation.json).

The initial unpacked validation did not build a PBO. The later 1.1.0 candidate passed 689 packaged checks in each of Russian and English; the author confirmed physical Ctrl+S on 30 December 2026. See [release validation](VALIDATION-1.1.0.md). Visual review remains author-controlled and Workshop publication is pending.
