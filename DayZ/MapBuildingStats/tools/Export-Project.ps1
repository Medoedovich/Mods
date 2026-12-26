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
$taskCatalogPath = Join-Path $Destination 'inputs\chernarusplus-catalog-groups.json'
$taskCatalog = Get-Content -LiteralPath $taskCatalogPath -Raw | ConvertFrom-Json
$taskCatalog.ClassifierSource = 'catalog/IOTCatalogAsset.c'
$taskCatalog.LocalizationSource = 'catalog/strings.json'
$taskCatalog.ClassifierSourceSHA256 = (Get-FileHash -LiteralPath (Join-Path $Destination 'catalog\IOTCatalogAsset.c')).Hash
$taskCatalog.LocalizationSHA256 = (Get-FileHash -LiteralPath (Join-Path $Destination 'catalog\strings.json')).Hash
foreach ($taskConfig in $taskCatalog.ConfigSources) {
    $taskConfig.Path = 'DZ/'+($taskConfig.Path -replace '^.*[\\/]DZ[\\/]','').Replace('\','/')
}
foreach ($taskClass in $taskCatalog.Classes) {
    if ($taskClass.ModelSource -match '^[A-Za-z]:[\\/]') {
        $taskClass.ModelSource = 'DZ/'+($taskClass.ModelSource -replace '^.*[\\/]DZ[\\/]','').Replace('\','/')
    }
}
Save-Json $taskCatalogPath $taskCatalog
$taskCatalogHash = (Get-FileHash -LiteralPath $taskCatalogPath).Hash
$taskCEPath = Join-Path $Destination 'reports\ce-chernarusplus\source.json'
$taskCE = Get-Content -LiteralPath $taskCEPath -Raw | ConvertFrom-Json
$taskCE.InputFile = 'inputs/chernarusplus-mapgrouppos.xml'
Save-Json $taskCEPath $taskCE
foreach ($taskDataset in 'ce-chernarusplus','map-chernarusplus') {
    $taskDatasetPath = Join-Path $Destination ('reports\'+$taskDataset)
    foreach ($taskGroupingFile in @(Get-ChildItem -LiteralPath $taskDatasetPath -Filter 'grouping-source*.json' -File -ErrorAction SilentlyContinue)) {
        $taskGroupingPath = $taskGroupingFile.FullName
        $taskGrouping = Get-Content -LiteralPath $taskGroupingPath -Raw | ConvertFrom-Json
        $taskGrouping.ClassifierSource = 'catalog/IOTCatalogAsset.c'
        $taskGrouping.ClassifierSourceSHA256 = $taskCatalog.ClassifierSourceSHA256
        $taskGrouping.GroupCatalogSHA256 = $taskCatalogHash
        Save-Json $taskGroupingPath $taskGrouping
    }
}
$taskValidationPath = Join-Path $Destination 'reports\map-chernarusplus\validation.json'
if (Test-Path -LiteralPath $taskValidationPath) {
    $taskValidation = Get-Content -LiteralPath $taskValidationPath -Raw | ConvertFrom-Json
    $taskValidation.RunDirectory = '(local run; profiles and logs are not distributed)'
    $taskValidation | Add-Member -NotePropertyName CollectorSourceSHA256 -NotePropertyValue (Get-FileHash -LiteralPath (Join-Path $Destination 'src\mbs\scripts\5_Mission\MBSScan.c')).Hash -Force
    $taskValidation | Add-Member -NotePropertyName Packaging -NotePropertyValue 'UNPACKED_MISSION' -Force
    $taskValidation | Add-Member -NotePropertyName PBOBuilt -NotePropertyValue $false -Force
    Save-Json $taskValidationPath $taskValidation
}
$taskUserProfile = [Environment]::GetFolderPath('UserProfile')
$taskPrivatePatterns = @($taskUserProfile,$taskUserProfile.Replace('\','\\'),$taskUserProfile.Replace('\','/'))
$taskPrivatePaths = @(Get-ChildItem -LiteralPath $Destination -Recurse -File | Select-String -SimpleMatch -Pattern $taskPrivatePatterns)
if ($taskPrivatePaths.Count) { throw 'Export still contains a local user path. Inspect the prepared files before publication.' }
[pscustomobject]@{Status='PROJECT_EXPORTED';Destination=$Destination;Files=@(Get-ChildItem -LiteralPath $Destination -Recurse -File).Count;PBOBuilt=$false} | ConvertTo-Json
