[CmdletBinding()]
param([string]$RunDirectory = '',[string]$OutputDirectory = '')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
if (!$RunDirectory) {
    $taskLast = Get-Content -LiteralPath (Join-Path $taskProject 'last-launch.json') -Raw | ConvertFrom-Json
    $RunDirectory = $taskLast.Runtime
}
$RunDirectory = (Resolve-Path -LiteralPath $RunDirectory).Path
$taskScans = @()
$taskInstanceSets = @()
$taskHashes = @()
$taskWorldName = ''
$taskRawHashes = @()
$taskRawCounts = @()
$taskExcludedCounts = @()
$taskExcludedRows = [Collections.Generic.List[object]]::new()
$taskExclusionPath = Join-Path $taskProject 'catalog\scan-exclusions.json'
$taskExclusions = @{}
if (Test-Path -LiteralPath $taskExclusionPath) {
    foreach ($taskExclusion in @(Get-Content -LiteralPath $taskExclusionPath -Raw | ConvertFrom-Json)) { $taskExclusions.Add($taskExclusion.Classname,$taskExclusion) }
}
function Get-TextHash([string[]]$Lines) {
    $taskHasher = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($taskHasher.ComputeHash([Text.Encoding]::UTF8.GetBytes(($Lines -join "`n"))))).Replace('-','') }
    finally { $taskHasher.Dispose() }
}
foreach ($taskPass in 1,2) {
    $taskPassPath = Join-Path $RunDirectory "profiles\MapBuildingStats\pass$taskPass"
    $taskScan = Get-Content -LiteralPath (Join-Path $taskPassPath 'scan.json') -Raw | ConvertFrom-Json
    if (!$taskWorldName) {
        $taskWorldDefinition = & (Join-Path $PSScriptRoot 'Get-WorldDefinition.ps1') -World $taskScan.WorldName
        $taskWorldName = $taskWorldDefinition.World
    }
    if ($taskScan.Status -ne 'COMPLETE' -or $taskScan.CompletedCells -ne $taskScan.Cells -or $taskScan.WorldName -ne $taskWorldName) {
        throw "Pass $taskPass is not a complete scan of the requested world."
    }
    if (!$taskScan.InstalledCECaptured) { throw "Pass $taskPass did not capture the installed CE input." }
    $taskInstances = @(Import-Csv -LiteralPath (Join-Path $taskPassPath 'instances.csv'))
    if ($taskInstances.Count -ne $taskScan.BuildingInstances -or !$taskInstances.Count) { throw "Pass $taskPass instance total is inconsistent." }
    $taskGroups = @($taskInstances | Group-Object -Property Classname)
    $taskCounts = @{}
    foreach ($taskGroup in $taskGroups) { $taskCounts[$taskGroup.Name] = $taskGroup.Count }
    if ($taskGroups.Count -ne @($taskScan.Buildings).Count) { throw "Pass $taskPass class total is inconsistent." }
    foreach ($taskEntry in $taskScan.Buildings) {
        if ($taskCounts[$taskEntry.Classname] -ne $taskEntry.Count) { throw "Pass $taskPass CSV/JSON mismatch for $($taskEntry.Classname)." }
    }
    [string[]]$taskRawSignatures = @($taskInstances | ForEach-Object { $_.Classname+'|'+$_.Model+'|'+$_.X+'|'+$_.Y+'|'+$_.Z })
    [Array]::Sort($taskRawSignatures,[StringComparer]::Ordinal)
    $taskRawHashes += Get-TextHash $taskRawSignatures
    $taskRawCounts += $taskInstances.Count
    $taskExcluded = @($taskInstances | Where-Object { $taskExclusions.ContainsKey($_.Classname) })
    $taskExcludedCounts += $taskExcluded.Count
    foreach ($taskExcludedRow in $taskExcluded) {
        $taskExcludedRows.Add([pscustomobject][ordered]@{Pass=$taskPass;Classname=$taskExcludedRow.Classname;Model=$taskExcludedRow.Model;X=$taskExcludedRow.X;Y=$taskExcludedRow.Y;Z=$taskExcludedRow.Z;Reason=$taskExclusions[$taskExcludedRow.Classname].Reason})
    }
    $taskInstances = @($taskInstances | Where-Object { !$taskExclusions.ContainsKey($_.Classname) })
    $taskScan.Buildings = @($taskScan.Buildings | Where-Object { !$taskExclusions.ContainsKey($_.Classname) })
    $taskScan.BuildingInstances = $taskInstances.Count
    if ($taskRawCounts[-1] -ne $taskScan.BuildingInstances+$taskExcluded.Count) {throw 'Exclusion accounting does not conserve the raw instance count.'}
    if ($taskExcluded.Count) { $taskScan.Scope += '; named script-created water-plane helpers excluded under catalog/scan-exclusions.json' }
    # Sort as an ordinal multiset: duplicate placements remain in the comparison.
    [string[]]$taskSignatures = @($taskInstances | ForEach-Object { $_.Classname+'|'+$_.Model+'|'+$_.X+'|'+$_.Y+'|'+$_.Z })
    [Array]::Sort($taskSignatures,[StringComparer]::Ordinal)
    $taskHashes += Get-TextHash $taskSignatures
    $taskScans += $taskScan
    $taskInstanceSets += ,$taskInstances
}
if ($taskScans[0].WorldSize -ne $taskScans[1].WorldSize -or $taskScans[0].GameVersion -ne $taskScans[1].GameVersion) { throw 'Passes used different worlds or game versions.' }
if ($taskHashes[0] -ne $taskHashes[1]) { throw 'The two grids returned different building instance multisets. Inspect both raw passes before publishing a report.' }
$taskSource = Join-Path $RunDirectory 'profiles\MapBuildingStats\pass1\installed-mapgrouppos.xml'
$taskSource2 = Join-Path $RunDirectory 'profiles\MapBuildingStats\pass2\installed-mapgrouppos.xml'
$taskCEHash = (Get-FileHash -LiteralPath $taskSource).Hash
if ($taskCEHash -ne (Get-FileHash -LiteralPath $taskSource2).Hash) { throw 'CE inputs changed between passes.' }
$taskLaunchManifestPath = Join-Path $RunDirectory 'launch.json'
$taskLaunchManifest = $null
if (Test-Path -LiteralPath $taskLaunchManifestPath) {
    $taskLaunchManifest = Get-Content -LiteralPath $taskLaunchManifestPath -Raw | ConvertFrom-Json
    if ($taskLaunchManifest.World -ne $taskWorldName) {throw 'The launch manifest and scanned world differ.'}
    if ($taskLaunchManifest.PSObject.Properties['CollectorSourceSHA256']) {
        $taskMissionSourcePath = Join-Path $taskLaunchManifest.Mission 'init.c'
        if ($taskLaunchManifest.SourceSHA256 -ne (Get-FileHash -LiteralPath $taskMissionSourcePath).Hash) {throw 'The scanned mission was modified after its launch manifest was created.'}
    }
}
[xml]$taskCE = [IO.File]::ReadAllText($taskSource)
$taskCEGroups = @($taskCE.SelectNodes('/map/group'))
if (!$taskCEGroups.Count) { throw 'The captured CE input has no groups.' }
$taskCECounts = @{}
foreach ($taskGroup in $taskCEGroups) {
    $taskName = [string]$taskGroup.name
    if (!$taskCECounts.ContainsKey($taskName)) { $taskCECounts[$taskName] = 0 }
    $taskCECounts[$taskName]++
}
$taskOutput = $OutputDirectory
if (!$taskOutput) { $taskOutput = Join-Path $RunDirectory 'reports' }
[IO.Directory]::CreateDirectory($taskOutput) | Out-Null
Copy-Item -LiteralPath $taskSource -Destination (Join-Path $taskOutput 'installed-mapgrouppos.xml') -Force
if ($taskExcludedRows.Count) { $taskExcludedRows | Export-Csv -LiteralPath (Join-Path $taskOutput 'scan-exclusions.csv') -NoTypeInformation -Encoding UTF8 }
$taskNative = $taskScans[0]
$taskRows = @()
$taskRank = 0
$taskCumulative = 0
foreach ($taskEntry in @($taskNative.Buildings | Sort-Object @{Expression='Count';Descending=$true},Classname)) {
    $taskRank++
    $taskCumulative += $taskEntry.Count
    $taskCECount = 0
    if ($taskCECounts.ContainsKey($taskEntry.Classname)) { $taskCECount = $taskCECounts[$taskEntry.Classname] }
    $taskRows += [pscustomobject][ordered]@{
        Rank=$taskRank; Classname=$taskEntry.Classname; Count=$taskEntry.Count;
        SharePercent=[Math]::Round(100.0*$taskEntry.Count/$taskNative.BuildingInstances,3);
        CumulativePercent=[Math]::Round(100.0*$taskCumulative/$taskNative.BuildingInstances,3);
        CEGroupCount=$taskCECount; Model=$taskEntry.Model
    }
}
$taskRows | Export-Csv -LiteralPath (Join-Path $taskOutput 'buildings.csv') -NoTypeInformation -Encoding UTF8
$taskCECounts.GetEnumerator() | Sort-Object @{Expression='Value';Descending=$true},Name | ForEach-Object {
    [pscustomobject][ordered]@{Classname=$_.Key;CEGroupCount=$_.Value}
} | Export-Csv -LiteralPath (Join-Path $taskOutput 'ce-groups.csv') -NoTypeInformation -Encoding UTF8
$taskUnnamed = @($taskNative.UnnamedStructures | Sort-Object @{Expression='Count';Descending=$true},Model)
if ($taskUnnamed.Count) { $taskUnnamed | Select-Object Model,Count | Export-Csv -LiteralPath (Join-Path $taskOutput 'unnamed-structures.csv') -NoTypeInformation -Encoding UTF8 }

# Position-level CE cross-check. Matching is one-to-one, same classname,
# nearest unused native object within one metre in 3D. No guessed aliases.
$taskByClass = @{}
$taskCulture = [Globalization.CultureInfo]::InvariantCulture
foreach ($taskObject in $taskInstanceSets[0]) {
    if (!$taskByClass.ContainsKey($taskObject.Classname)) { $taskByClass[$taskObject.Classname] = [Collections.Generic.List[object]]::new() }
    $taskByClass[$taskObject.Classname].Add([pscustomobject]@{
        Classname=$taskObject.Classname;Model=$taskObject.Model;
        X=[double]::Parse($taskObject.X,$taskCulture);Y=[double]::Parse($taskObject.Y,$taskCulture);Z=[double]::Parse($taskObject.Z,$taskCulture);Used=$false
    })
}
$taskMatched = 0
$taskUnmatched = [Collections.Generic.List[object]]::new()
foreach ($taskGroup in $taskCEGroups) {
    $taskName = [string]$taskGroup.name
    $taskCoordinates = ([string]$taskGroup.pos).Trim() -split '\s+'
    if ($taskCoordinates.Count -ne 3) { throw "Malformed CE position for $taskName" }
    $taskX = [double]::Parse($taskCoordinates[0],$taskCulture)
    $taskY = [double]::Parse($taskCoordinates[1],$taskCulture)
    $taskZ = [double]::Parse($taskCoordinates[2],$taskCulture)
    $taskBest = $null
    $taskBestDistance = 1.0000001
    if ($taskByClass.ContainsKey($taskName)) {
        foreach ($taskCandidate in $taskByClass[$taskName]) {
            if ($taskCandidate.Used) { continue }
            $taskDX=$taskCandidate.X-$taskX; $taskDZ=$taskCandidate.Z-$taskZ
            if ([Math]::Abs($taskDX) -gt 1 -or [Math]::Abs($taskDZ) -gt 1) { continue }
            $taskDY=$taskCandidate.Y-$taskY
            $taskDistance=$taskDX*$taskDX+$taskDY*$taskDY+$taskDZ*$taskDZ
            if ($taskDistance -le 1 -and $taskDistance -lt $taskBestDistance) { $taskBest=$taskCandidate; $taskBestDistance=$taskDistance }
        }
    }
    if ($null -ne $taskBest) { $taskBest.Used=$true; $taskMatched++ }
    else { $taskUnmatched.Add([pscustomobject][ordered]@{Classname=$taskName;X=$taskX;Y=$taskY;Z=$taskZ}) }
}
$taskUnmatched | Export-Csv -LiteralPath (Join-Path $taskOutput 'ce-unmatched.csv') -NoTypeInformation -Encoding UTF8
if (!$taskUnmatched.Count) { '"Classname","X","Y","Z"' | Set-Content -LiteralPath (Join-Path $taskOutput 'ce-unmatched.csv') -Encoding UTF8 }
$taskMapWithoutCE = @($taskByClass.Values | ForEach-Object {$_} | Where-Object {!$_.Used})
$taskMapWithoutCE | Select-Object Classname,Model,X,Y,Z | Export-Csv -LiteralPath (Join-Path $taskOutput 'map-without-ce.csv') -NoTypeInformation -Encoding UTF8
if (!$taskMapWithoutCE.Count) { '"Classname","Model","X","Y","Z"' | Set-Content -LiteralPath (Join-Path $taskOutput 'map-without-ce.csv') -Encoding UTF8 }
$taskAllClassnames = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach ($taskName in $taskByClass.Keys) { [void]$taskAllClassnames.Add($taskName) }
foreach ($taskName in $taskCECounts.Keys) { [void]$taskAllClassnames.Add($taskName) }
$taskAudit = @($taskAllClassnames | ForEach-Object {
    $taskName = $_
    $taskMapCount = 0
    $taskMatchedCount = 0
    if ($taskByClass.ContainsKey($taskName)) {
        $taskMapCount = $taskByClass[$taskName].Count
        foreach ($taskCandidate in $taskByClass[$taskName]) {if ($taskCandidate.Used) {$taskMatchedCount++}}
    }
    $taskCECount = 0
    if ($taskCECounts.ContainsKey($taskName)) { $taskCECount = $taskCECounts[$taskName] }
    $taskStatus = 'MATCHED'
    if (!$taskCECount) { $taskStatus = 'NO_CE_GROUP_FOR_CLASS' }
    elseif ($taskMatchedCount -ne $taskMapCount -or $taskMatchedCount -ne $taskCECount) { $taskStatus = 'POSITION_OR_COUNT_DIFFERENCE' }
    [pscustomobject][ordered]@{
        Classname=$taskName;MapCount=$taskMapCount;CECount=$taskCECount;Matched=$taskMatchedCount;
        MapWithoutCE=$taskMapCount-$taskMatchedCount;CEWithoutMap=$taskCECount-$taskMatchedCount;Status=$taskStatus
    }
} | Sort-Object @{Expression='MapWithoutCE';Descending=$true},Classname)
$taskAudit | Export-Csv -LiteralPath (Join-Path $taskOutput 'ce-comparison.csv') -NoTypeInformation -Encoding UTF8
$taskPartialClasses = @($taskAudit | Where-Object Status -eq 'POSITION_OR_COUNT_DIFFERENCE').Count
$taskClassesWithoutCE = @($taskAudit | Where-Object Status -eq 'NO_CE_GROUP_FOR_CLASS').Count
$taskValidation = [ordered]@{
    Status='TWO_GRID_SCAN_VERIFIED'; World=$taskNative.WorldName; MapName=$taskWorldDefinition.Name; GameVersion=$taskNative.GameVersion;
    WorldSize=$taskNative.WorldSize; Bounds='0 <= X,Z <= WorldSize'; CellSizes=@($taskScans | ForEach-Object {$_.CellSize});
    CompletedCells=@($taskScans | ForEach-Object {$_.CompletedCells});
    InstanceMultisetSHA256=$taskHashes[0]; MatchingInstanceMultisets=$true;
    RawInstanceMultisetSHA256=$taskRawHashes;RawInstanceMultisetsMatch=($taskRawHashes[0] -eq $taskRawHashes[1]);
    RawBuildingInstances=$taskRawCounts;ExcludedInstances=$taskExcludedCounts;
    ExcludedClasses=@($taskExcludedRows | Select-Object -ExpandProperty Classname -Unique);
    BuildingInstances=$taskNative.BuildingInstances; BuildingClasses=@($taskNative.Buildings).Count;
    UnnamedStructureInstances=$taskNative.UnnamedStructureInstances; UnnamedStructureModels=$taskUnnamed.Count;
    CEGroupInstances=$taskCEGroups.Count; CEGroupClasses=$taskCECounts.Count; CEMatchedWithinOneMetre=$taskMatched;
    CEUnmatchedInstances=$taskUnmatched.Count; CESourceSHA256=$taskCEHash;
    MapInstancesWithoutCE=$taskMapWithoutCE.Count;MapClassesWithoutAnyCE=$taskClassesWithoutCE;ClassesWithPartialCEMismatch=$taskPartialClasses;
    Scope=$taskNative.Scope; FullWRPEnumerationProven=$false;
    ElapsedSeconds=@($taskScans | ForEach-Object {$_.ElapsedSeconds});
    RunDirectory=$RunDirectory; GeneratedAt=(Get-Date -Format o)
}
if (Test-Path -LiteralPath $taskExclusionPath) {
    $taskPolicyText=[IO.File]::ReadAllText($taskExclusionPath).Replace("`r`n","`n").TrimEnd([char[]]"`r`n")+"`n"
    $taskValidation['ExclusionPolicy']='catalog/scan-exclusions.json'
    $taskValidation['ExclusionPolicySHA256']=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($taskPolicyText)))
    $taskValidation['ExclusionPolicyHashFormat']='UTF-8 LF'
}
if ($null -ne $taskLaunchManifest -and $taskLaunchManifest.PSObject.Properties['CollectorSourceSHA256']) {
    $taskValidation['CollectorSourceSHA256'] = $taskLaunchManifest.CollectorSourceSHA256
    $taskValidation['MissionSourceSHA256'] = $taskLaunchManifest.SourceSHA256
    $taskValidation['SourceHashFormat'] = $taskLaunchManifest.SourceHashFormat
    $taskValidation['Packaging'] = $taskLaunchManifest.Packaging
    $taskValidation['PBOBuilt'] = $false
}
if ($taskNative.PSObject.Properties['CollectorVersion']) { $taskValidation['CollectorVersion'] = $taskNative.CollectorVersion }
if ($taskNative.PSObject.Properties['CESourcePath']) { $taskValidation['CESourcePath'] = $taskNative.CESourcePath }
$taskValidation['CESourceFile'] = 'installed-mapgrouppos.xml'
$taskReferenceCEPath = Join-Path $taskProject ('inputs\'+$taskWorldName+'-mapgrouppos.xml')
if (Test-Path -LiteralPath $taskReferenceCEPath) {
    $taskValidation['ReferenceCESourceSHA256'] = (Get-FileHash -LiteralPath $taskReferenceCEPath).Hash
    $taskValidation['MatchesReferenceCE'] = $taskValidation.ReferenceCESourceSHA256 -eq $taskCEHash
}
$taskValidation | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $taskOutput 'validation.json') -Encoding UTF8
$taskMarkdown = [Collections.Generic.List[string]]::new()
$taskMarkdown.Add(('# {0}: объекты карты и сравнение с CE' -f $taskWorldDefinition.Name))
$taskMarkdown.Add('')
$taskMarkdown.Add(('DayZ **{0}**. Подсчитано **{1:N0}** объектов Building/House, **{2}** точных classnames.' -f $taskNative.GameVersion,$taskNative.BuildingInstances,@($taskNative.Buildings).Count))
$taskMarkdown.Add('')
$taskMarkdown.Add('Источник: объекты загруженной штатной карты, возвращённые `GetObjectsAtPosition`, с признаком `IsBuilding()` либо классом-наследником `House`. Это широкое семейство движка: помимо зданий сюда входят фонари, опоры, ворота и части ручьёв. Миссия не создаёт здания и не запускает CE. Границы — вся площадь мира; учитывается положение начала координат объекта. Варианты классов не объединены. Итог нельзя трактовать как число только архитектурных зданий.')
$taskMarkdown.Add('')
$taskMarkdown.Add(('Для учитываемых объектов два прохода с ячейками **512 м** и **384 м** и обратным порядком обхода дали одинаковое мультимножество classname/модель/координаты (SHA-256 `{0}`). Это проверка согласованности обхода, а не доказательство перечисления всех записей WRP и внутренних прокси моделей.' -f $taskHashes[0]))
$taskMarkdown.Add('')
if ($taskExcludedRows.Count) {
    $taskMarkdown.Add(('Перед проверкой совпадения исключены только перечисленные в [политике исключений](../../catalog/scan-exclusions.json) служебные классы. Исключено по проходам: **{0}** и **{1}** объектов. Сырые количества: {2} и {3}; исходные данные сохранены. [Исключённые экземпляры](scan-exclusions.csv). После этого все оставшиеся экземпляры совпали; любые другие расхождения по-прежнему останавливают отчёт.' -f $taskExcludedCounts[0],$taskExcludedCounts[1],$taskRawCounts[0],$taskRawCounts[1]))
    $taskMarkdown.Add('')
}
$taskMarkdown.Add(('Отдельно обнаружено **{0:N0}** безымянных объектов структур, **{1}** моделей. Они перечислены в `unnamed-structures.csv`; предполагаемые classnames им не назначались. Точный охват указан в validation.json. Другие объекты без доступного класса, растительность, камни и внутренние прокси не входят в рейтинг.' -f $taskNative.UnnamedStructureInstances,$taskUnnamed.Count))
$taskMarkdown.Add('')
$taskMarkdown.Add(('Штатный `mapgrouppos.xml` прочитан самой игрой из подключённых ресурсов: **{0:N0}** CE-групп, **{1}** классов. Сопоставлено по классу и координатам в пределах 1 м: **{2:N0}**; не сопоставлено: **{3:N0}**. CE-группа не считается самостоятельным доказательством существования объекта; её число вынесено в отдельную колонку.' -f $taskCEGroups.Count,$taskCECounts.Count,$taskMatched,$taskUnmatched.Count))
$taskMarkdown.Add('')
$taskMarkdown.Add('В сравнении используется именно [CE-файл установленной игры](installed-mapgrouppos.xml). Его SHA-256 и сравнение с отдельным официальным XML-снимком записаны в validation.json.')
$taskMarkdown.Add('')
if ($taskValidation.Contains('MatchesReferenceCE') -and !$taskValidation.MatchesReferenceCE) {
    $taskMarkdown.Add('**Установленный CE-файл отличается от официального XML-снимка в inputs.** Этот аудит и списки классов без CE относятся к файлу установленной игры; отдельный CE-рейтинг может отражать другую редакцию данных.')
    $taskMarkdown.Add('')
}
$taskMarkdown.Add(('Объектов карты без соответствующей позиции CE: **{0}**. Классов без единой группы CE: **{1}**. Классов, которые присутствуют в CE, но имеют расхождения по количеству или координатам: **{2}**.' -f $taskMapWithoutCE.Count,$taskClassesWithoutCE,$taskPartialClasses))
$taskMarkdown.Add('')
$taskMarkdown.Add('Отсутствие CE-записи само по себе не означает ошибку разработчиков: у объекта может намеренно не быть лута. Полное совпадение зарегистрированных классов подтверждает их покрытие в пределах данного обхода, но не исключает пропущенные классы целиком или недоступные API объекты. Поэтому этот отчёт является проверкой согласованности, а не доказательством полноты всех зданий карты.')
$taskMarkdown.Add('')
$taskMarkdown.Add('Аудит по классам: [ce-comparison.csv](ce-comparison.csv). Координаты объектов карты без CE: [map-without-ce.csv](map-without-ce.csv). Координаты CE без объекта карты: [ce-unmatched.csv](ce-unmatched.csv).')
$taskMarkdown.Add('')
$taskMarkdown.Add('Отдельный список классов с нулём размещений CE: [по группам](REPORT-NO-CE.ru.md), [English](REPORT-NO-CE.en.md), [CSV](classes-without-ce.csv). Это классы, целиком отсутствующие в mapgrouppos.xml, с количеством найденных экземпляров.')
$taskMarkdown.Add('')
$taskMarkdown.Add('Полный рейтинг: [buildings.csv](buildings.csv). Список CE: [ce-groups.csv](ce-groups.csv). Данные проверки: [validation.json](validation.json). Полный дамп координат создаётся локально в профиле запуска, `MapBuildingStats/pass1/instances.csv`; он не включён в публикацию.')
$taskMarkdown.Add('')
$taskMarkdown.Add('| Место | Classname | Экземпляры | Доля, % | CE-группы |')
$taskMarkdown.Add('|---:|---|---:|---:|---:|')
foreach ($taskEntry in ($taskRows | Select-Object -First 50)) {
    $taskMarkdown.Add(('| {0} | `{1}` | {2} | {3} | {4} |' -f $taskEntry.Rank,$taskEntry.Classname,$taskEntry.Count,$taskEntry.SharePercent,$taskEntry.CEGroupCount))
}
[IO.File]::WriteAllLines((Join-Path $taskOutput 'REPORT.ru.md'),$taskMarkdown,[Text.UTF8Encoding]::new($false))
$taskGroupCatalogPath = Join-Path $taskProject ('inputs\'+$taskNative.WorldName+'-catalog-groups.json')
if (Test-Path -LiteralPath $taskGroupCatalogPath) {
    & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $taskOutput -CatalogFile $taskGroupCatalogPath -Dataset MAP -WithoutCE | Out-Null
    & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $taskOutput -CatalogFile $taskGroupCatalogPath -Dataset MAP -WithoutCE -Language English | Out-Null
}
$taskValidation | ConvertTo-Json -Depth 5
