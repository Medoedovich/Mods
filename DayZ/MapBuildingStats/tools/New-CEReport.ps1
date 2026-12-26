[CmdletBinding()]
param(
    [string]$InputFile = '',
    [string]$OutputDirectory = '',
    [string]$SourceUrl = '',
    [string]$CatalogFile = '',
    [ValidateSet('chernarusplus','enoch','sakhal','nasdara')][string]$World='chernarusplus'
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
$taskWorldDefinition = & (Join-Path $PSScriptRoot 'Get-WorldDefinition.ps1') -World $World
$World = $taskWorldDefinition.World
if (!$SourceUrl) { $SourceUrl = 'https://github.com/BohemiaInteractive/DayZ-Central-Economy/blob/master/dayzOffline.'+$World+'/mapgrouppos.xml' }
if (!$CatalogFile) { $CatalogFile = Join-Path $taskProject ('inputs\'+$World+'-catalog-groups.json') }
if (!$InputFile) { $InputFile = Join-Path $taskProject ('inputs\'+$World+'-mapgrouppos.xml') }
if (!$OutputDirectory) { $OutputDirectory = Join-Path $taskProject ('reports\ce-'+$World) }
$InputFile = (Resolve-Path -LiteralPath $InputFile).Path
$OutputDirectory = [IO.Path]::GetFullPath($OutputDirectory)
$taskSettings = [Xml.XmlReaderSettings]::new()
$taskSettings.DtdProcessing = [Xml.DtdProcessing]::Prohibit
$taskSettings.XmlResolver = $null
$taskReader = [Xml.XmlReader]::Create($InputFile,$taskSettings)
$taskXml = [Xml.XmlDocument]::new()
try { $taskXml.Load($taskReader) } finally { $taskReader.Dispose() }
if ($taskXml.DocumentElement.Name -ne 'map') { throw 'Expected mapgrouppos.xml with a <map> root.' }
$taskGroups = @($taskXml.SelectNodes('/map/group'))
if (!$taskGroups.Count) { throw 'No CE groups found.' }
# Exact ordinal keys preserve classname spelling and distinct variants.
$taskCounts = [Collections.Generic.Dictionary[string,int]]::new([StringComparer]::Ordinal)
$taskPlacements = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
$taskDuplicateEntries = 0
foreach ($taskGroup in $taskGroups) {
    $taskName = $taskGroup.GetAttribute('name')
    if ($taskName -notmatch '^[A-Za-z0-9_]+$') { throw "Unexpected CE classname: $taskName" }
    if (!$taskGroup.HasAttribute('pos')) { throw "Missing CE position: $taskName" }
    if (!$taskCounts.ContainsKey($taskName)) { $taskCounts.Add($taskName,0) }
    $taskCounts[$taskName]++
    $taskKey = $taskName+'|'+$taskGroup.GetAttribute('pos')+'|'+$taskGroup.GetAttribute('rpy')+'|'+$taskGroup.GetAttribute('a')
    if (!$taskPlacements.Add($taskKey)) { $taskDuplicateEntries++ }
}
$taskRank = 0
$taskRunning = 0
$taskRows = @($taskCounts.GetEnumerator() | Sort-Object @{Expression='Value';Descending=$true},Key | ForEach-Object {
    $taskRank++
    $taskRunning += $_.Value
    [pscustomobject][ordered]@{
        Rank=$taskRank; Classname=$_.Key; Count=$_.Value;
        SharePercent=[Math]::Round(100.0*$_.Value/$taskGroups.Count,3);
        CumulativePercent=[Math]::Round(100.0*$taskRunning/$taskGroups.Count,3)
    }
})
if ($taskRunning -ne $taskGroups.Count) { throw 'Count conservation check failed.' }
$taskHash = (Get-FileHash -LiteralPath $InputFile -Algorithm SHA256).Hash
$taskMetadata = [ordered]@{
    SchemaVersion=1; Status='CE_XML_COUNT_COMPLETE'; World=$World; MapName=$taskWorldDefinition.Name;
    Scope='Registered static Central Economy group entries in the supplied mapgrouppos.xml; not a census of all terrain buildings';
    SourceUrl=$SourceUrl; InputFile=$InputFile; SourceSHA256=$taskHash;
    SourceBytes=(Get-Item -LiteralPath $InputFile).Length;
    GroupEntries=$taskGroups.Count; ExactClassnames=$taskCounts.Count;
    ExactDuplicatePlacementEntries=$taskDuplicateEntries; DuplicatesRemoved=$false;
    GameVersion='Not established from this XML'; NativeScanPerformed=$false;
    CountConservationPassed=$true; GeneratedAt=(Get-Date -Format o)
}
[IO.Directory]::CreateDirectory($OutputDirectory) | Out-Null
$taskRows | Export-Csv -LiteralPath (Join-Path $OutputDirectory 'classnames.csv') -NoTypeInformation -Encoding UTF8
$taskMetadata | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $OutputDirectory 'source.json') -Encoding UTF8
$taskGrouping = $null
if (Test-Path -LiteralPath $CatalogFile) {
    $taskGrouping = & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $OutputDirectory -CatalogFile $CatalogFile
    & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $OutputDirectory -CatalogFile $CatalogFile -Language English | Out-Null
    $taskMetadata['Grouping'] = [ordered]@{Report='REPORT-GROUPED.ru.md';CSV='classnames-grouped.csv';EnglishReport='REPORT-GROUPED.en.md';EnglishCSV='classnames-grouped.en.csv';LeafGroups=$taskGrouping.LeafGroups;Categories=$taskGrouping.Categories;CountConservationPassed=$taskGrouping.CountConservationPassed}
    $taskMetadata | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $OutputDirectory 'source.json') -Encoding UTF8
}
$taskMarkdown = [Collections.Generic.List[string]]::new()
$taskMarkdown.Add(('# {0}: частотность зарегистрированных групп CE' -f $taskWorldDefinition.Name))
$taskMarkdown.Add('')
$taskMarkdown.Add(('**{0} записей, {1} точных classnames.** Источник: [официальный mapgrouppos.xml]({2}).' -f $taskGroups.Count,$taskCounts.Count,$SourceUrl))
$taskMarkdown.Add('')
$taskMarkdown.Add('Рейтинг предназначен для выбора приоритета подготовки лут-раскладок объектов, уже зарегистрированных в CE. Полный список по убыванию: [classnames.csv](classnames.csv). Цветовые и повреждённые варианты классов не объединены.')
$taskMarkdown.Add('')
if ($null -ne $taskGrouping) {
    $taskMarkdown.Add('Разделение как в Proxy Placement Tool: [отчёт по категориям, подкатегориям и семействам](REPORT-GROUPED.ru.md), [CSV по группам](classnames-grouped.csv), [итоги групп](groups.csv).')
    $taskMarkdown.Add('')
}
$taskMarkdown.Add('Единица подсчёта — запись `<map><group name="..." pos="..." ... />`. Это позиции групп Central Economy, а не перепись всех объектов мира. В списке встречаются дома, сараи, теплицы, уличные туалеты, остовы и другие лут-объекты. Самостоятельно созданные сервером объекты и отсутствующие в этом XML здания не учитываются. Число не обозначает количество лут-точек или одновременно появляющихся предметов.')
$taskMarkdown.Add('')
$taskMarkdown.Add('Настройки и точки внутри группы задаются отдельно в `mapgroupproto.xml`. По документации [Bohemia Interactive](https://community.bistudio.com/wiki/DayZ%3ADiag_Menu), перед экспортом позиций для нового объекта его группу добавляют в этот файл. Поэтому отсутствие класса в mapgrouppos.xml не доказывает отсутствие такого объекта на карте.')
$taskMarkdown.Add('')
$taskMarkdown.Add(('Контроль: сумма Count совпадает с числом записей XML; повторов с одинаковыми name/pos/rpy/a: **{0}** (не удалялись). SHA-256 исходника: `{1}`. Версия игры из XML не устанавливается. Дата обработки: {2}.' -f $taskDuplicateEntries,$taskHash,(Get-Date -Format 'yyyy-MM-dd')))
$taskMarkdown.Add('')
$taskMarkdown.Add('| Место | Точный classname | Записей CE | Доля, % | Накопленная доля, % |')
$taskMarkdown.Add('|---:|---|---:|---:|---:|')
foreach ($taskRow in $taskRows) {
    $taskMarkdown.Add(('| {0} | `{1}` | {2} | {3} | {4} |' -f $taskRow.Rank,$taskRow.Classname,$taskRow.Count,$taskRow.SharePercent,$taskRow.CumulativePercent))
}
[IO.File]::WriteAllLines((Join-Path $OutputDirectory 'REPORT.ru.md'),$taskMarkdown,[Text.UTF8Encoding]::new($false))
$taskMetadata | ConvertTo-Json -Depth 4
