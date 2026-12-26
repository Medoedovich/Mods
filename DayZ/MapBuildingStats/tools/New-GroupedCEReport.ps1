[CmdletBinding()]
param([string]$ReportDirectory = '',[string]$CatalogFile = '',[ValidateSet('CE','MAP')][string]$Dataset = 'CE')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
if (!$ReportDirectory) { $ReportDirectory = Join-Path $taskProject 'reports\ce-chernarusplus' }
if (!$CatalogFile) { $CatalogFile = Join-Path $taskProject 'inputs\chernarusplus-catalog-groups.json' }
$taskCatalog = Get-Content -LiteralPath $CatalogFile -Raw | ConvertFrom-Json
$taskCountLabel = 'Записей CE'
if ($Dataset -eq 'MAP') {
    $taskSource = Get-Content -LiteralPath (Join-Path $ReportDirectory 'validation.json') -Raw | ConvertFrom-Json
    $taskRows = @(Import-Csv -LiteralPath (Join-Path $ReportDirectory 'buildings.csv'))
    $taskExpectedTotal = $taskSource.BuildingInstances
    $taskExpectedClasses = $taskSource.BuildingClasses
    $taskInputHash = $taskSource.CESourceSHA256
    $taskCountLabel = 'Объектов Building/House'
} else {
    $taskSource = Get-Content -LiteralPath (Join-Path $ReportDirectory 'source.json') -Raw | ConvertFrom-Json
    $taskRows = @(Import-Csv -LiteralPath (Join-Path $ReportDirectory 'classnames.csv'))
    $taskExpectedTotal = $taskSource.GroupEntries
    $taskExpectedClasses = $taskSource.ExactClassnames
    $taskInputHash = $taskSource.SourceSHA256
}
if ($taskCatalog.World -ne 'chernarusplus') { throw 'Expected a ChernarusPlus grouping catalog.' }
$taskByClass = [Collections.Generic.Dictionary[string,object]]::new([StringComparer]::Ordinal)
foreach ($taskDefinition in $taskCatalog.Classes) { $taskByClass.Add($taskDefinition.Classname,$taskDefinition) }
function Get-OrderIndex([object[]]$Values,[string]$Value) {
    $taskIndex = [Array]::IndexOf($Values,$Value)
    if ($taskIndex -lt 0) { throw "Unknown editor group code: $Value" }
    return $taskIndex
}
$taskClassified = @($taskRows | ForEach-Object {
    if (!$taskByClass.ContainsKey($_.Classname)) { throw "No editor group for classname: $($_.Classname). Refresh the grouping catalog." }
    $taskDefinition = $taskByClass[$_.Classname]
    $taskSubOrder = 0
    $taskFamilyOrder = 0
    if ($taskDefinition.Subcategory) {
        $taskOrderName = switch ($taskDefinition.Category) {
            'RESIDENTIAL' {'Residential'}; 'INDUSTRIAL' {'Industrial'}; 'SPECIFIC' {'Specific'}; 'WRECKS' {'Wrecks'}
            default {throw "Unexpected subcategory on $($taskDefinition.Classname)"}
        }
        $taskSubOrder = Get-OrderIndex @($taskCatalog.Order.$taskOrderName) $taskDefinition.Subcategory
    }
    if ($taskDefinition.Family) {
        $taskFamilyOrderName = switch ($taskDefinition.Subcategory) {
            'HOUSE' {'Houses'}; 'CITY' {'City'}; 'VEHICLES' {'Vehicles'}
            default {throw "Unexpected family on $($taskDefinition.Classname)"}
        }
        $taskFamilyOrder = Get-OrderIndex @($taskCatalog.Order.$taskFamilyOrderName) $taskDefinition.Family
    }
    [pscustomobject][ordered]@{
        Classname=$_.Classname; Count=[int]$_.Count; GlobalRank=[int]$_.Rank;
        Category=$taskDefinition.Category; CategoryLabel=$taskDefinition.CategoryLabel;
        Subcategory=$taskDefinition.Subcategory; SubcategoryLabel=$taskDefinition.SubcategoryLabel;
        Family=$taskDefinition.Family; FamilyLabel=$taskDefinition.FamilyLabel;
        GroupKey=$taskDefinition.GroupKey; GroupLabel=$taskDefinition.GroupLabel; Model=$taskDefinition.Model;
        CategoryOrder=(Get-OrderIndex @($taskCatalog.Order.Categories) $taskDefinition.Category);
        SubcategoryOrder=$taskSubOrder; FamilyOrder=$taskFamilyOrder
    }
} | Sort-Object CategoryOrder,SubcategoryOrder,FamilyOrder,@{Expression='Count';Descending=$true},Classname)
$taskGroups = @($taskClassified | Group-Object -Property GroupKey | ForEach-Object {
    $taskFirst = $_.Group[0]
    [pscustomobject][ordered]@{
        GroupKey=$_.Name; GroupLabel=$taskFirst.GroupLabel;
        Category=$taskFirst.Category; CategoryLabel=$taskFirst.CategoryLabel;
        Subcategory=$taskFirst.Subcategory; SubcategoryLabel=$taskFirst.SubcategoryLabel;
        Family=$taskFirst.Family; FamilyLabel=$taskFirst.FamilyLabel;
        Classes=$_.Count; Count=[int](($_.Group | Measure-Object -Property Count -Sum).Sum);
        CategoryOrder=$taskFirst.CategoryOrder; SubcategoryOrder=$taskFirst.SubcategoryOrder; FamilyOrder=$taskFirst.FamilyOrder
    }
} | Sort-Object CategoryOrder,SubcategoryOrder,FamilyOrder)
$taskGroupIndex = @{}
foreach ($taskGroup in $taskGroups) { $taskGroupIndex.Add($taskGroup.GroupKey,$taskGroup) }
$taskGroupRank = @{}
$taskOutputRows = @($taskClassified | ForEach-Object {
    if (!$taskGroupRank.ContainsKey($_.GroupKey)) { $taskGroupRank[$_.GroupKey] = 0 }
    $taskGroupRank[$_.GroupKey]++
    [pscustomobject][ordered]@{
        Group=$_.GroupLabel; RankInGroup=$taskGroupRank[$_.GroupKey]; Classname=$_.Classname; Count=$_.Count;
        GroupInstances=$taskGroupIndex[$_.GroupKey].Count;
        ShareInGroupPercent=[Math]::Round(100.0*$_.Count/$taskGroupIndex[$_.GroupKey].Count,3);
        GlobalRank=$_.GlobalRank; Category=$_.Category; Subcategory=$_.Subcategory; Family=$_.Family;
        GroupKey=$_.GroupKey; Model=$_.Model
    }
})
$taskCategories = @($taskClassified | Group-Object -Property Category | ForEach-Object {
    [pscustomobject][ordered]@{
        Category=$_.Name; Label=$_.Group[0].CategoryLabel; Classes=$_.Count;
        Count=[int](($_.Group | Measure-Object -Property Count -Sum).Sum);
        Groups=@($taskGroups | Where-Object Category -eq $_.Name).Count; Order=$_.Group[0].CategoryOrder
    }
} | Sort-Object Order)
$taskTotal = [int](($taskOutputRows | Measure-Object -Property Count -Sum).Sum)
$taskGroupTotal = [int](($taskGroups | Measure-Object -Property Count -Sum).Sum)
$taskCategoryTotal = [int](($taskCategories | Measure-Object -Property Count -Sum).Sum)
if ($taskTotal -ne $taskExpectedTotal -or $taskGroupTotal -ne $taskTotal -or $taskCategoryTotal -ne $taskTotal -or $taskOutputRows.Count -ne $taskExpectedClasses) {
    throw 'Grouped counts do not conserve the original CE instances/classnames.'
}
$taskOutputRows | Export-Csv -LiteralPath (Join-Path $ReportDirectory 'classnames-grouped.csv') -NoTypeInformation -Encoding UTF8
$taskGroups | Select-Object GroupKey,GroupLabel,Classes,Count | Export-Csv -LiteralPath (Join-Path $ReportDirectory 'groups.csv') -NoTypeInformation -Encoding UTF8
$taskCategories | Select-Object Category,Label,Classes,Count,Groups | Export-Csv -LiteralPath (Join-Path $ReportDirectory 'categories.csv') -NoTypeInformation -Encoding UTF8
$taskMetadata = [ordered]@{
    Status='GROUPED_REPORT_COMPLETE'; Dataset=$Dataset; World='chernarusplus'; GroupEntries=$taskTotal; Classes=$taskOutputRows.Count;
    Categories=$taskCategories.Count; LeafGroups=$taskGroups.Count; CountConservationPassed=$true;
    Classifier=$taskCatalog.Classifier; ClassifierSource=$taskCatalog.ClassifierSource; ClassifierSourceSHA256=$taskCatalog.ClassifierSourceSHA256;
    EditorReferenceChecks=$taskCatalog.EditorReferenceChecks; GroupCatalogSHA256=(Get-FileHash -LiteralPath $CatalogFile).Hash;
    CEInputSHA256=$taskInputHash; ModelSource=$taskCatalog.ModelSource;
    UnclassifiedClasses=@($taskClassified | Where-Object Category -eq 'UNCATEGORIZED').Count;
    GeneratedAt=(Get-Date -Format o)
}
$taskMetadata | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $ReportDirectory 'grouping-source.json') -Encoding UTF8
$taskMarkdown = [Collections.Generic.List[string]]::new()
if ($Dataset -eq 'MAP') { $taskMarkdown.Add('# ChernarusPlus: объекты карты по группам редактора') }
else { $taskMarkdown.Add('# ChernarusPlus: частотность CE по группам редактора') }
$taskMarkdown.Add('')
$taskMarkdown.Add(('**{0} {4} · {1} точных classnames · {2} категорий · {3} конечных групп.**' -f $taskTotal,$taskOutputRows.Count,$taskCategories.Count,$taskGroups.Count,$taskCountLabel.ToLowerInvariant()))
$taskMarkdown.Add('')
$taskMarkdown.Add('Иерархия, порядок разделов и русские названия взяты из текущего Proxy Placement Tool: категория → подкатегория → семейство → точный classname. Группы определены по пути модели. Внутри конечной группы классы отсортированы по убыванию количества. Цветовые и повреждённые варианты не объединены.')
$taskMarkdown.Add('')
if ($Dataset -eq 'MAP') {
    $taskMarkdown.Add('Источник количества — независимый обход загруженной карты, два совпавших прохода. Охват: объекты Building/House с доступным classname, включая здания, фонари, ворота и элементы ручьёв. Это широкое семейство движка. Безымянные модели считаются отдельно и в этот рейтинг не включены. Подробное сравнение с CE и ограничения: [основной отчёт](REPORT.ru.md).')
} else {
    $taskMarkdown.Add('Источник количества — только `mapgrouppos.xml`. Охват — зарегистрированные статические группы CE. Это не полный подсчёт всех зданий карты. Некоторые группы включают остовы, контейнеры, теплицы и другие лут-объекты; состав сохранён, как в редакторе.')
}
$taskMarkdown.Add('')
$taskFlatName = 'classnames.csv'
if ($Dataset -eq 'MAP') { $taskFlatName = 'buildings.csv' }
$taskMarkdown.Add(('Файлы: [CSV по группам](classnames-grouped.csv), [итоги конечных групп](groups.csv), [итоги категорий](categories.csv), [общий рейтинг]({0}), [проверка группировки](grouping-source.json).' -f $taskFlatName))
$taskMarkdown.Add('')
$taskMarkdown.Add(('Проверка: все {0} classnames распределены по одному разу, сумма количества до и после группировки — {1}. Синтаксический адаптер правил проверен на {2} существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `../../inputs/chernarusplus-catalog-groups.json`.' -f $taskOutputRows.Count,$taskTotal,$taskCatalog.EditorReferenceChecks))
$taskMarkdown.Add('')
$taskMarkdown.Add('## Итоги по категориям')
$taskMarkdown.Add('')
$taskMarkdown.Add(('| Категория | Classnames | {0} | Групп |' -f $taskCountLabel))
$taskMarkdown.Add('|---|---:|---:|---:|')
foreach ($taskCategory in $taskCategories) {
    $taskMarkdown.Add(('| {0} | {1} | {2} | {3} |' -f $taskCategory.Label,$taskCategory.Classes,$taskCategory.Count,$taskCategory.Groups))
}
$taskMarkdown.Add('')
function Add-ClassTable([object[]]$ClassRows) {
    $taskMarkdown.Add('')
    $taskMarkdown.Add(('| Место в группе | Точный classname | {0} |' -f $taskCountLabel))
    $taskMarkdown.Add('|---:|---|---:|')
    foreach ($taskClassRow in $ClassRows) {
        $taskMarkdown.Add(('| {0} | `{1}` | {2} |' -f $taskClassRow.RankInGroup,$taskClassRow.Classname,$taskClassRow.Count))
    }
    $taskMarkdown.Add('')
}
foreach ($taskCategory in $taskCategories) {
    $taskMarkdown.Add(('## {0} — {1} записей, {2} classnames' -f $taskCategory.Label,$taskCategory.Count,$taskCategory.Classes))
    $taskMarkdown.Add('')
    $taskCategoryRows = @($taskClassified | Where-Object Category -eq $taskCategory.Category)
    $taskSubs = @($taskCategoryRows | Group-Object -Property Subcategory | Sort-Object { $_.Group[0].SubcategoryOrder })
    foreach ($taskSub in $taskSubs) {
        if ($taskSub.Name) {
            $taskMarkdown.Add(('### {0} — {1} записей, {2} classnames' -f $taskSub.Group[0].SubcategoryLabel,(($taskSub.Group | Measure-Object -Property Count -Sum).Sum),$taskSub.Count))
            $taskMarkdown.Add('')
        }
        foreach ($taskGroup in @($taskGroups | Where-Object { $_.Category -eq $taskCategory.Category -and $_.Subcategory -eq $taskSub.Name })) {
            if ($taskGroup.Family) {
                $taskMarkdown.Add(('#### {0} — {1} записей, {2} classnames' -f $taskGroup.FamilyLabel,$taskGroup.Count,$taskGroup.Classes))
            }
            Add-ClassTable @($taskOutputRows | Where-Object GroupKey -eq $taskGroup.GroupKey)
        }
    }
}
[IO.File]::WriteAllLines((Join-Path $ReportDirectory 'REPORT-GROUPED.ru.md'),$taskMarkdown,[Text.UTF8Encoding]::new($false))
[pscustomobject]$taskMetadata
