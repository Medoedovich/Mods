[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Destination)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
$Destination = [IO.Path]::GetFullPath($Destination)
if ((Test-Path -LiteralPath $Destination) -and @(Get-ChildItem -LiteralPath $Destination -Force).Count) {
    throw 'Export destination must be new or empty; existing project files will not be overwritten.'
}
[IO.Directory]::CreateDirectory($Destination) | Out-Null
foreach ($taskName in @('.gitattributes','.gitignore','README.md','README.ru.md','LICENSE.md','catalog','inputs','mission','package','reports','src','tools')) {
    Copy-Item -LiteralPath (Join-Path $taskProject $taskName) -Destination $Destination -Recurse
}
# Keep source/report bytes stable in Git; official XML retains its exact bytes.
foreach ($taskTextFile in (Get-ChildItem -LiteralPath $Destination -Recurse -File | Where-Object Extension -ne '.xml')) {
    $taskText = [IO.File]::ReadAllText($taskTextFile.FullName).Replace("`r`n","`n").TrimEnd([char[]]"`r`n")+"`n"
    [IO.File]::WriteAllText($taskTextFile.FullName,$taskText,[Text.UTF8Encoding]::new($false))
}
function Save-Json([string]$Path,[object]$Data) {
    $taskJson = ($Data | ConvertTo-Json -Depth 10).Replace("`r`n","`n")+"`n"
    [IO.File]::WriteAllText($Path,$taskJson,[Text.UTF8Encoding]::new($false))
}
$taskCatalogs = @{}
$taskClassifierHash = (Get-FileHash -LiteralPath (Join-Path $Destination 'catalog\IOTCatalogAsset.c')).Hash
$taskLocaleHash = (Get-FileHash -LiteralPath (Join-Path $Destination 'catalog\strings.json')).Hash
foreach ($taskCatalogFile in (Get-ChildItem -LiteralPath (Join-Path $Destination 'inputs') -Filter '*-catalog-groups.json' -File)) {
    $taskCatalogPath = $taskCatalogFile.FullName
    $taskCatalog = Get-Content -LiteralPath $taskCatalogPath -Raw | ConvertFrom-Json
    $taskCatalog.ClassifierSource = 'catalog/IOTCatalogAsset.c'
    $taskCatalog.LocalizationSource = 'catalog/strings.json'
    $taskCatalog.ClassifierSourceSHA256 = $taskClassifierHash
    $taskCatalog.LocalizationSHA256 = $taskLocaleHash
    foreach ($taskConfig in $taskCatalog.ConfigSources) {
        $taskConfig.Path = 'DZ/'+($taskConfig.Path -replace '^.*[\\/]DZ[\\/]','').Replace('\','/')
    }
    foreach ($taskClass in $taskCatalog.Classes) {
        if ($taskClass.ModelSource -match '^[A-Za-z]:[\\/]') {
            $taskClass.ModelSource = 'DZ/'+($taskClass.ModelSource -replace '^.*[\\/]DZ[\\/]','').Replace('\','/')
        }
    }
    Save-Json $taskCatalogPath $taskCatalog
    $taskCatalogs.Add($taskCatalog.World,(Get-FileHash -LiteralPath $taskCatalogPath).Hash)
}
foreach ($taskDatasetDirectory in (Get-ChildItem -LiteralPath (Join-Path $Destination 'reports') -Directory)) {
    $taskDatasetPath = $taskDatasetDirectory.FullName
    $taskCEPath = Join-Path $taskDatasetPath 'source.json'
    if (Test-Path -LiteralPath $taskCEPath) {
        $taskCE = Get-Content -LiteralPath $taskCEPath -Raw | ConvertFrom-Json
        $taskCE.InputFile = 'inputs/'+$taskCE.World+'-mapgrouppos.xml'
        Save-Json $taskCEPath $taskCE
    }
    foreach ($taskGroupingFile in @(Get-ChildItem -LiteralPath $taskDatasetPath -Filter 'grouping-source*.json' -File -ErrorAction SilentlyContinue)) {
        $taskGroupingPath = $taskGroupingFile.FullName
        $taskGrouping = Get-Content -LiteralPath $taskGroupingPath -Raw | ConvertFrom-Json
        $taskGrouping.ClassifierSource = 'catalog/IOTCatalogAsset.c'
        if (!$taskCatalogs.ContainsKey($taskGrouping.World)) {throw ('Missing grouping catalog for '+$taskGrouping.World)}
        $taskGrouping.ClassifierSourceSHA256 = $taskClassifierHash
        $taskGrouping.GroupCatalogSHA256 = $taskCatalogs[$taskGrouping.World]
        if ($taskGrouping.PSObject.Properties['ComparisonSource']) {
            $taskGrouping.ComparisonSHA256 = (Get-FileHash -LiteralPath (Join-Path $taskDatasetPath $taskGrouping.ComparisonSource)).Hash
        }
        Save-Json $taskGroupingPath $taskGrouping
    }
}
foreach ($taskMapDirectory in (Get-ChildItem -LiteralPath (Join-Path $Destination 'reports') -Directory -Filter 'map-*')) {
    $taskValidationPath = Join-Path $taskMapDirectory.FullName 'validation.json'
    if (!(Test-Path -LiteralPath $taskValidationPath)) {continue}
    $taskValidation = Get-Content -LiteralPath $taskValidationPath -Raw | ConvertFrom-Json
    $taskValidation.RunDirectory = '(local run; profiles and logs are not distributed)'
    # Keep the collector hash recorded for that run, including historical scans.
    $taskValidation | Add-Member -NotePropertyName Packaging -NotePropertyValue 'UNPACKED_MISSION' -Force
    $taskValidation | Add-Member -NotePropertyName PBOBuilt -NotePropertyValue $false -Force
    Save-Json $taskValidationPath $taskValidation
}
$taskUserProfile = [Environment]::GetFolderPath('UserProfile')
$taskPrivatePatterns = @($taskUserProfile,$taskUserProfile.Replace('\','\\'),$taskUserProfile.Replace('\','/'))
$taskPrivatePaths = @(Get-ChildItem -LiteralPath $Destination -Recurse -File | Select-String -SimpleMatch -Pattern $taskPrivatePatterns)
if ($taskPrivatePaths.Count) { throw 'Export still contains a local user path. Inspect the prepared files before publication.' }
[pscustomobject]@{Status='PROJECT_EXPORTED';Destination=$Destination;Files=@(Get-ChildItem -LiteralPath $Destination -Recurse -File).Count;PBOBuilt=$false} | ConvertTo-Json
