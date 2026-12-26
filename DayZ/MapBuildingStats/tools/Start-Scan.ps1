[CmdletBinding()]
param(
    [string]$GameDirectory = 'D:\SteamLibrary\steamapps\common\DayZ',
    [switch]$PrepareOnly,
    [ValidateSet('chernarusplus','enoch','sakhal','nasdara')][string]$World='chernarusplus'
)
$ErrorActionPreference = 'Stop'
$taskProject = Split-Path -Parent $PSScriptRoot
$taskWorldDefinition = & (Join-Path $PSScriptRoot 'Get-WorldDefinition.ps1') -World $World
$World = $taskWorldDefinition.World
$taskExe = Join-Path $GameDirectory 'DayZDiag_x64.exe'
if (!(Test-Path -LiteralPath $taskExe)) { throw "DayZDiag not found: $taskExe" }
if (!$PrepareOnly -and (Get-Process -Name DayZDiag_x64,DayZ_x64 -ErrorAction SilentlyContinue)) {
    throw 'DayZ is already running. Save any placement first; this launcher never closes an existing scene.'
}
$taskRuntime = Join-Path $taskProject ('runs\'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff')+'-'+$World)
$taskMission = Join-Path $taskRuntime ('collect.'+$World)
$taskProfiles = Join-Path $taskRuntime 'profiles'
[IO.Directory]::CreateDirectory($taskMission) | Out-Null
[IO.Directory]::CreateDirectory($taskProfiles) | Out-Null
$taskCollectorSource = [IO.File]::ReadAllText((Join-Path $taskProject 'src\mbs\scripts\5_Mission\MBSScan.c')).Replace("`r`n","`n").TrimEnd([char[]]"`r`n")+"`n"
$taskSource = $taskCollectorSource+"`n"+[IO.File]::ReadAllText((Join-Path $taskProject 'mission\init.c')).Replace("`r`n","`n").TrimEnd([char[]]"`r`n")+"`n"
[IO.File]::WriteAllText((Join-Path $taskMission 'init.c'),$taskSource,[Text.UTF8Encoding]::new($false))
$taskArgs = @(('"-mission='+$taskMission+'"'),('"-profiles='+$taskProfiles+'"'),('"-storage='+(Join-Path $taskRuntime 'storage')+'"'),'-window','-noPause','-noSplash','-doLogs')
$taskLaunch = [ordered]@{
    Packaging='UNPACKED_MISSION'; World=$World; MapName=$taskWorldDefinition.Name; Runtime=$taskRuntime; Mission=$taskMission;
    Profiles=$taskProfiles; GameExecutable=$taskExe; FileVersion=(Get-Item -LiteralPath $taskExe).VersionInfo.FileVersion;
    PreparedAt=(Get-Date -Format o); PID=$null; Arguments=$taskArgs; SourceSHA256=(Get-FileHash -LiteralPath (Join-Path $taskMission 'init.c')).Hash;
    CollectorSourceSHA256=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($taskCollectorSource))); SourceHashFormat='UTF-8 LF'
}
if (!$PrepareOnly) {
    $taskProcess = Start-Process -FilePath $taskExe -WorkingDirectory $GameDirectory -ArgumentList $taskArgs -WindowStyle Hidden -PassThru
    $taskLaunch.PID = $taskProcess.Id
}
$taskLaunch | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskRuntime 'launch.json') -Encoding UTF8
if (!$PrepareOnly) {
    $taskLaunch | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskProject 'last-launch.json') -Encoding UTF8
    $taskLaunch | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $taskProject ('last-launch.'+$World+'.json')) -Encoding UTF8
}
$taskLaunch | ConvertTo-Json -Depth 4
