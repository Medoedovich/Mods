[CmdletBinding()]
param(
    [ValidateSet('chernarusplus','enoch','sakhal','nasdara')][string[]]$Worlds=@('enoch','sakhal','nasdara'),
    [string]$GameDirectory='D:\SteamLibrary\steamapps\common\DayZ',
    [switch]$CloseExistingGame,
    [string]$ResumeRunDirectory=''
)
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$taskProject=Split-Path -Parent $PSScriptRoot
$taskExe=Join-Path $GameDirectory 'DayZDiag_x64.exe'
$taskBatch=Join-Path $taskProject ('runs\batch-'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
[IO.Directory]::CreateDirectory($taskBatch) | Out-Null
$taskState=[ordered]@{Status='STARTING';StartedAt=(Get-Date -Format o);CurrentWorld='';Worlds=$Worlds;Results=@();LastClientKeptOpen=$false}
function Save-BatchState { $taskState | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $taskBatch 'batch.json') -Encoding UTF8 }
function Read-SharedText([string]$Path) {
    $taskStream=[IO.FileStream]::new($Path,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::ReadWrite)
    $taskReader=[IO.StreamReader]::new($taskStream)
    try {return $taskReader.ReadToEnd()} finally {$taskReader.Dispose()}
}
function Close-CollectorProcess([object]$Launch) {
    $taskRun=[IO.Path]::GetFullPath($Launch.Runtime)
    $taskAllowed=[IO.Path]::GetFullPath((Join-Path $taskProject 'runs'))+[IO.Path]::DirectorySeparatorChar
    if (!$taskRun.StartsWith($taskAllowed,[StringComparison]::OrdinalIgnoreCase) -or $Launch.Packaging -ne 'UNPACKED_MISSION') {throw 'Refusing to stop a process outside this collector workspace.'}
    $taskClient=Get-Process -Id $Launch.PID -ErrorAction SilentlyContinue
    if (!$taskClient) {return}
    if ($taskClient.ProcessName -ne 'DayZDiag_x64' -or ![string]::Equals($taskClient.Path,$taskExe,[StringComparison]::OrdinalIgnoreCase)) {throw 'The stored collector PID does not identify the expected DayZDiag executable.'}
    if ($Launch.PreparedAt -is [datetime]) { $taskPrepared=$Launch.PreparedAt.ToLocalTime() }
    elseif ($Launch.PreparedAt -is [datetimeoffset]) { $taskPrepared=$Launch.PreparedAt.LocalDateTime }
    else { $taskPrepared=[datetimeoffset]::Parse([string]$Launch.PreparedAt,[Globalization.CultureInfo]::InvariantCulture).LocalDateTime }
    $taskDelay=($taskClient.StartTime-$taskPrepared).TotalSeconds
    if ($taskDelay -lt -5 -or $taskDelay -gt 120) {throw 'The stored collector PID appears to have been reused.'}
    Stop-Process -Id $taskClient.Id -Force
    $taskClient.WaitForExit(15000) | Out-Null
}
Save-BatchState
try {
    $taskExisting=@(Get-Process -Name DayZDiag_x64,DayZ_x64 -ErrorAction SilentlyContinue)
    $taskResumeLaunch=$null
    if ($ResumeRunDirectory) {
        $taskResumeLaunch=Get-Content -LiteralPath (Join-Path $ResumeRunDirectory 'launch.json') -Raw | ConvertFrom-Json
        if ($taskResumeLaunch.World -ne $Worlds[0] -or $taskExisting.Count -ne 1 -or $taskExisting[0].Id -ne $taskResumeLaunch.PID) {throw 'The resumed run is not the first requested world or its original client is not running.'}
        $taskResumeRoot=[IO.Path]::GetFullPath($taskResumeLaunch.Runtime)
        $taskAllowedRoot=[IO.Path]::GetFullPath((Join-Path $taskProject 'runs'))+[IO.Path]::DirectorySeparatorChar
        if (!$taskResumeRoot.StartsWith($taskAllowedRoot,[StringComparison]::OrdinalIgnoreCase)) {throw 'Resumed run must stay inside the collector workspace.'}
    }
    elseif ($taskExisting.Count) {
        if (!$CloseExistingGame) {throw 'Save and close the current DayZ scene, or explicitly pass -CloseExistingGame after saving it.'}
        if ($taskExisting.Count -ne 1 -or $taskExisting[0].ProcessName -ne 'DayZDiag_x64' -or ![string]::Equals($taskExisting[0].Path,$taskExe,[StringComparison]::OrdinalIgnoreCase)) {throw 'An unexpected or ambiguous DayZ process is running; close it manually.'}
        Stop-Process -Id $taskExisting[0].Id -Force
        $taskExisting[0].WaitForExit(15000) | Out-Null
    }
    $taskLaunch=$null
    foreach ($taskWorld in $Worlds) {
        if ($null -ne $taskLaunch) {Close-CollectorProcess $taskLaunch}
        $taskState.Status='SCANNING'
        $taskState.CurrentWorld=$taskWorld
        Save-BatchState
        if ($null -ne $taskResumeLaunch) { $taskLaunch=$taskResumeLaunch; $taskResumeLaunch=$null }
        else { $taskLaunch=& (Join-Path $PSScriptRoot 'Start-Scan.ps1') -World $taskWorld -GameDirectory $GameDirectory | ConvertFrom-Json }
        Write-Output ('SCAN_STARTED '+$taskWorld+' PID='+$taskLaunch.PID+' Runtime='+$taskLaunch.Runtime)
        $taskDeadline=(Get-Date).AddMinutes(20)
        $taskLastProgress=''
        do {
            $taskClient=Get-Process -Id $taskLaunch.PID -ErrorAction SilentlyContinue
            if (!$taskClient) {throw ('DayZDiag exited during '+$taskWorld)}
            $taskLog=Get-ChildItem -LiteralPath $taskLaunch.Profiles -Filter 'script*.log' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
            if ($taskLog) {
                $taskLogText=Read-SharedText $taskLog.FullName
                if ($taskLogText -match 'Can.t compile|Virtual Machine Exception|\[MBS\] SAVE_FAILED|\[MBS\] FAILED|\[MBS\] UNSUPPORTED_WORLD') {throw ('Native collector error in '+$taskLog.FullName)}
            }
            $taskComplete=0
            $taskProgress=@()
            foreach ($taskPass in 1,2) {
                $taskScanPath=Join-Path $taskLaunch.Profiles ('MapBuildingStats\pass'+$taskPass+'\scan.json')
                if (!(Test-Path -LiteralPath $taskScanPath)) {continue}
                try {$taskScan=Read-SharedText $taskScanPath | ConvertFrom-Json} catch {continue}
                if ($taskScan.WorldName -ne $taskWorld) {throw ('Native world differs from the requested world: '+$taskScan.WorldName)}
                $taskProgress+=('pass'+$taskPass+'='+$taskScan.CompletedCells+'/'+$taskScan.Cells)
                if ($taskScan.Status -eq 'COMPLETE' -and $taskScan.CompletedCells -eq $taskScan.Cells) {$taskComplete++}
            }
            $taskProgressText=$taskProgress -join ' '
            if ($taskProgressText -and $taskProgressText -ne $taskLastProgress) {Write-Output ('SCAN_PROGRESS '+$taskWorld+' '+$taskProgressText);$taskLastProgress=$taskProgressText}
            if ($taskComplete -eq 2) {break}
            Start-Sleep -Seconds 2
        } while ((Get-Date) -lt $taskDeadline)
        if ($taskComplete -ne 2) {throw ('Collector timeout for '+$taskWorld)}
        $taskState.Status='REPORTING'
        Save-BatchState
        $taskScanPath=Join-Path $taskLaunch.Profiles 'MapBuildingStats\pass1\scan.json'
        & (Join-Path $PSScriptRoot 'Update-CatalogGroups.ps1') -World $taskWorld -NativeScanFile $taskScanPath -InputFile (Join-Path $taskProject ('inputs\'+$taskWorld+'-mapgrouppos.xml')) | Out-Host
        $taskReportDirectory=Join-Path $taskProject ('reports\map-'+$taskWorld)
        $taskReport=& (Join-Path $PSScriptRoot 'New-Report.ps1') -RunDirectory $taskLaunch.Runtime -OutputDirectory $taskReportDirectory | ConvertFrom-Json
        & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $taskReportDirectory -Dataset MAP | Out-Null
        & (Join-Path $PSScriptRoot 'New-GroupedCEReport.ps1') -ReportDirectory $taskReportDirectory -Dataset MAP -Language English | Out-Null
        & (Join-Path $PSScriptRoot 'New-CEReport.ps1') -World $taskWorld | Out-Null
        $taskState.Results+=@([ordered]@{World=$taskWorld;Runtime=$taskLaunch.Runtime;Reports=$taskReportDirectory;MapObjects=$taskReport.BuildingInstances;MapClasses=$taskReport.BuildingClasses;ClassesWithoutCE=$taskReport.MapClassesWithoutAnyCE;MapObjectsWithoutCE=$taskReport.MapInstancesWithoutCE;CEUnmatched=$taskReport.CEUnmatchedInstances;MatchesReferenceCE=$taskReport.MatchesReferenceCE;PID=$taskLaunch.PID})
        Save-BatchState
        Write-Output ('AUDIT_COMPLETE '+$taskWorld+' map='+$taskReport.BuildingInstances+' classesWithoutCE='+$taskReport.MapClassesWithoutAnyCE+' objectsWithoutCE='+$taskReport.MapInstancesWithoutCE)
    }
    $taskState.Status='COMPLETE'
    $taskState.LastClientKeptOpen=$true
    $taskState.CompletedAt=(Get-Date -Format o)
    Save-BatchState
    $taskState | ConvertTo-Json -Depth 6
} catch {
    $taskState.Status='FAILED'
    $taskState['Error']=$_.Exception.Message
    Save-BatchState
    throw
}
