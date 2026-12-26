[CmdletBinding()]
param([string]$ReportDirectory = '',[string]$CatalogFile = '',[ValidateSet('CE','MAP')][string]$Dataset = 'CE',[ValidateSet('Russian','English')][string]$Language = 'Russian')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
if (!$ReportDirectory) { $ReportDirectory = Join-Path $taskProject 'reports\ce-chernarusplus' }
$taskEnglish = $Language -eq 'English'
$taskSuffix = ''
if ($taskEnglish) { $taskSuffix = '.en' }
$taskLabels = @{}
if ($taskEnglish) {
    $taskTranslations = Get-Content -LiteralPath (Join-Path $taskProject 'catalog\strings.json') -Raw | ConvertFrom-Json
    foreach ($taskTranslation in $taskTranslations) { $taskLabels.Add([string]$taskTranslation[0],[string]$taskTranslation[1]) }
}
function Get-EnglishLabel([string]$Key) {
    if (!$taskLabels.ContainsKey($Key)) { throw "Missing English group label: $Key" }
    return $taskLabels[$Key]
}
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
if ($taskEnglish) {
    $taskCountLabel = 'CE placements'
    if ($Dataset -eq 'MAP') { $taskCountLabel = 'Building/House objects' }
}
$taskWorld = $taskSource.World
$taskWorldDefinition = & (Join-Path $PSScriptRoot 'Get-WorldDefinition.ps1') -World $taskWorld
if (!$CatalogFile) { $CatalogFile = Join-Path $taskProject ('inputs\'+$taskWorld+'-catalog-groups.json') }
$taskCatalog = Get-Content -LiteralPath $CatalogFile -Raw | ConvertFrom-Json
if ($taskCatalog.World -ne $taskWorld) { throw 'The report and grouping catalog describe different worlds.' }
$taskCatalogLink = '../../inputs/'+$taskWorld+'-catalog-groups.json'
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
    $taskCategoryLabel = $taskDefinition.CategoryLabel
    $taskSubLabel = $taskDefinition.SubcategoryLabel
    $taskFamilyLabel = $taskDefinition.FamilyLabel
    if ($taskEnglish) {
        $taskCategoryLabel = Get-EnglishLabel ('CATEGORY_'+$taskDefinition.Category)
        if ($taskDefinition.Subcategory) {
            $taskPrefix = $taskDefinition.Category+'_SUB_'
            if ($taskDefinition.Category -eq 'WRECKS') { $taskPrefix = 'WRECK_SUB_' }
            $taskSubLabel = Get-EnglishLabel ($taskPrefix+$taskDefinition.Subcategory)
        }
        if ($taskDefinition.Family) {
            if ($taskDefinition.Category -eq 'WRECKS') { $taskFamilyLabel = Get-EnglishLabel ('VEHICLE_TYPE_'+$taskDefinition.Family) }
            elseif ($taskDefinition.Family.StartsWith('HOUSE_')) { $taskFamilyLabel = (Get-EnglishLabel 'RESIDENTIAL_FAMILY_HOUSE')+' '+$taskDefinition.Family.Substring(6) }
            elseif ($taskDefinition.Family.StartsWith('BLOCK_')) { $taskFamilyLabel = 'HouseBlock '+$taskDefinition.Family.Substring(6) }
            elseif ($taskDefinition.Family -eq 'OTHER') {
                $taskFamilyLabel = Get-EnglishLabel ('RESIDENTIAL_FAMILY_OTHER_'+$taskDefinition.Subcategory)
            }
            else { $taskFamilyLabel = Get-EnglishLabel ('RESIDENTIAL_FAMILY_'+$taskDefinition.Family) }
        }
    }
    $taskGroupLabel = (@($taskCategoryLabel,$taskSubLabel,$taskFamilyLabel) | Where-Object {$_}) -join ' → '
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
        Category=$taskDefinition.Category; CategoryLabel=$taskCategoryLabel;
        Subcategory=$taskDefinition.Subcategory; SubcategoryLabel=$taskSubLabel;
        Family=$taskDefinition.Family; FamilyLabel=$taskFamilyLabel;
        GroupKey=$taskDefinition.GroupKey; GroupLabel=$taskGroupLabel; Model=$taskDefinition.Model;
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
        ShareInGroupPercent=$(if ($taskEnglish) {[Math]::Round(100.0*$_.Count/$taskGroupIndex[$_.GroupKey].Count,3).ToString('0.###',[Globalization.CultureInfo]::InvariantCulture)} else {[Math]::Round(100.0*$_.Count/$taskGroupIndex[$_.GroupKey].Count,3)});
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
$taskOutputRows | Export-Csv -LiteralPath (Join-Path $ReportDirectory ('classnames-grouped'+$taskSuffix+'.csv')) -NoTypeInformation -Encoding UTF8
$taskGroups | Select-Object GroupKey,GroupLabel,Classes,Count | Export-Csv -LiteralPath (Join-Path $ReportDirectory ('groups'+$taskSuffix+'.csv')) -NoTypeInformation -Encoding UTF8
$taskCategories | Select-Object Category,Label,Classes,Count,Groups | Export-Csv -LiteralPath (Join-Path $ReportDirectory ('categories'+$taskSuffix+'.csv')) -NoTypeInformation -Encoding UTF8
$taskMetadata = [ordered]@{
    Status='GROUPED_REPORT_COMPLETE'; Dataset=$Dataset; Language=$Language; World=$taskWorld; MapName=$taskWorldDefinition.Name; GroupEntries=$taskTotal; Classes=$taskOutputRows.Count;
    Categories=$taskCategories.Count; LeafGroups=$taskGroups.Count; CountConservationPassed=$true;
    Classifier=$taskCatalog.Classifier; ClassifierSource=$taskCatalog.ClassifierSource; ClassifierSourceSHA256=$taskCatalog.ClassifierSourceSHA256;
    EditorReferenceChecks=$taskCatalog.EditorReferenceChecks; GroupCatalogSHA256=(Get-FileHash -LiteralPath $CatalogFile).Hash;
    CEInputSHA256=$taskInputHash; ModelSource=$taskCatalog.ModelSource;
    UnclassifiedClasses=@($taskClassified | Where-Object Category -eq 'UNCATEGORIZED').Count;
    GeneratedAt=(Get-Date -Format o)
}
$taskMetadata | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $ReportDirectory ('grouping-source'+$taskSuffix+'.json')) -Encoding UTF8
if ($taskEnglish) {
    $taskEnglishMarkdown = [Collections.Generic.List[string]]::new()
    $taskTitle = '# '+$taskWorldDefinition.Name+': CE placement frequency by building group'
    if ($Dataset -eq 'MAP') { $taskTitle = '# '+$taskWorldDefinition.Name+': map objects by building group' }
    $taskEnglishMarkdown.Add($taskTitle)
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add(('**{0} {4} · {1} exact classnames · {2} categories · {3} groups.**' -f $taskTotal.ToString('N0',[Globalization.CultureInfo]::InvariantCulture),$taskOutputRows.Count,$taskCategories.Count,$taskGroups.Count,$taskCountLabel))
    $taskEnglishMarkdown.Add('')
    if ($Dataset -eq 'CE') {
        $taskEnglishMarkdown.Add(('Use this ranking to prioritise loot-layout work on {0}. Each count is the number of registered static Central Economy group placements for an exact classname in `mapgrouppos.xml`.' -f $taskWorldDefinition.Name))
        $taskEnglishMarkdown.Add('')
        $taskEnglishMarkdown.Add('**Scope:** this is a CE placement list, not a census of every building on the terrain. It includes sheds, containers, wrecks, greenhouses and other loot objects. A classname absent from this XML may still exist on the map. Counts do not represent loot-point counts or the number of items spawned.')
        $taskEnglishMarkdown.Add('')
        $taskEnglishMarkdown.Add(('Source: [Bohemia Interactive''s official mapgrouppos.xml]({0}). The game version is not established by this XML alone.' -f $taskSource.SourceUrl))
        if ($taskSource.ExactDuplicatePlacementEntries -gt 0) {
            $taskEnglishMarkdown.Add('')
            $taskEnglishMarkdown.Add(('The source contains **{0} duplicate placement record(s)** with identical name/position/rotation attributes. They are retained in the totals; counts reflect XML entries rather than deduplicated objects.' -f $taskSource.ExactDuplicatePlacementEntries))
        }
    } else {
        $taskEnglishMarkdown.Add('Counts come from an independent scan of the loaded terrain, verified by two matching grid passes. Building/House is a broad engine family which includes buildings, lamps, gates and stream segments. Unnamed models are counted separately and excluded from this ranking. See the [map scan and CE comparison (Russian)](REPORT.ru.md) for scope and limitations.')
    }
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add('Groups follow the same hierarchy and order as Proxy Placement Tool: category → subcategory → family → exact classname. Group labels use the editor''s English translations and are determined from model paths. Classnames are sorted by descending count within each final group. Colour and damage variants remain separate.')
    $taskEnglishMarkdown.Add('')
    $taskFlatName = 'classnames.csv'
    if ($Dataset -eq 'MAP') { $taskFlatName = 'buildings.csv' }
    $taskEnglishMarkdown.Add(('Downloads: [grouped CSV](classnames-grouped.en.csv), [group totals](groups.en.csv), [category totals](categories.en.csv), [overall ranking]({0}), [validation metadata](grouping-source.en.json).' -f $taskFlatName))
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add(('Validation: all {0} classnames appear in exactly one final group; the total remains {1}. The grouping rules pass {2} existing editor reference checks. Model sources and checksums are recorded in the [catalog snapshot]({3}).' -f $taskOutputRows.Count,$taskTotal.ToString('N0',[Globalization.CultureInfo]::InvariantCulture),$taskCatalog.EditorReferenceChecks,$taskCatalogLink))
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add('[Russian version](REPORT-GROUPED.ru.md).')
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add('## Category totals')
    $taskEnglishMarkdown.Add('')
    $taskEnglishMarkdown.Add(('| Category | Classnames | {0} | Groups |' -f $taskCountLabel))
    $taskEnglishMarkdown.Add('|---|---:|---:|---:|')
    foreach ($taskCategory in $taskCategories) { $taskEnglishMarkdown.Add(('| {0} | {1} | {2} | {3} |' -f $taskCategory.Label,$taskCategory.Classes,$taskCategory.Count,$taskCategory.Groups)) }
    $taskEnglishMarkdown.Add('')
    foreach ($taskCategory in $taskCategories) {
        $taskEnglishMarkdown.Add(('## {0} — {1} placements, {2} classnames' -f $taskCategory.Label,$taskCategory.Count,$taskCategory.Classes))
        $taskEnglishMarkdown.Add('')
        $taskCategoryRows = @($taskClassified | Where-Object Category -eq $taskCategory.Category)
        foreach ($taskSub in @($taskCategoryRows | Group-Object -Property Subcategory | Sort-Object { $_.Group[0].SubcategoryOrder })) {
            if ($taskSub.Name) {
                $taskEnglishMarkdown.Add(('### {0} — {1} placements, {2} classnames' -f $taskSub.Group[0].SubcategoryLabel,(($taskSub.Group | Measure-Object -Property Count -Sum).Sum),$taskSub.Count))
                $taskEnglishMarkdown.Add('')
            }
            foreach ($taskGroup in @($taskGroups | Where-Object { $_.Category -eq $taskCategory.Category -and $_.Subcategory -eq $taskSub.Name })) {
                if ($taskGroup.Family) {
                    $taskEnglishMarkdown.Add(('#### {0} — {1} placements, {2} classnames' -f $taskGroup.FamilyLabel,$taskGroup.Count,$taskGroup.Classes))
                    $taskEnglishMarkdown.Add('')
                }
                $taskEnglishMarkdown.Add(('| Rank in group | Exact classname | {0} |' -f $taskCountLabel))
                $taskEnglishMarkdown.Add('|---:|---|---:|')
                foreach ($taskRow in @($taskOutputRows | Where-Object GroupKey -eq $taskGroup.GroupKey)) { $taskEnglishMarkdown.Add(('| {0} | `{1}` | {2} |' -f $taskRow.RankInGroup,$taskRow.Classname,$taskRow.Count)) }
                $taskEnglishMarkdown.Add('')
            }
        }
    }
    $taskEnglishText = ($taskEnglishMarkdown -join "`n").TrimEnd()+"`n"
    [IO.File]::WriteAllText((Join-Path $ReportDirectory 'REPORT-GROUPED.en.md'),$taskEnglishText,[Text.UTF8Encoding]::new($false))
    [pscustomobject]$taskMetadata
    return
}
$taskMarkdown = [Collections.Generic.List[string]]::new()
if ($Dataset -eq 'MAP') { $taskMarkdown.Add(('# {0}: объекты карты по группам редактора' -f $taskWorldDefinition.Name)) }
else { $taskMarkdown.Add(('# {0}: частотность CE по группам редактора' -f $taskWorldDefinition.Name)) }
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
$taskMarkdown.Add(('Проверка: все {0} classnames распределены по одному разу, сумма количества до и после группировки — {1}. Синтаксический адаптер правил проверен на {2} существующих примерах из кода редактора. Источники моделей и их контрольные суммы записаны в `{3}`.' -f $taskOutputRows.Count,$taskTotal,$taskCatalog.EditorReferenceChecks,$taskCatalogLink))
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
