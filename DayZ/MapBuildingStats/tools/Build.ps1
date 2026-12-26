[CmdletBinding()]
param([switch]$Pack,[string]$Tools = '')
$ErrorActionPreference = 'Stop'
$taskProject = Split-Path -Parent $PSScriptRoot
$taskBuild = Join-Path $taskProject ('build\'+(Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$taskAddon = Join-Path $taskBuild 'mbs'
$taskPackage = Join-Path $taskBuild '@MapBuildingStats'
[IO.Directory]::CreateDirectory($taskAddon) | Out-Null
[IO.Directory]::CreateDirectory((Join-Path $taskPackage 'addons')) | Out-Null
Get-ChildItem -LiteralPath (Join-Path $taskProject 'src\mbs') -Force | Copy-Item -Destination $taskAddon -Recurse
Copy-Item -LiteralPath (Join-Path $taskProject 'package\mod.cpp') -Destination $taskPackage
Copy-Item -LiteralPath (Join-Path $taskProject 'LICENSE.md') -Destination $taskPackage
if ($Pack) {
    if (!$Tools) { throw 'Pass -Tools with the official DayZ Tools directory when using -Pack.' }
    $taskBuilder = Join-Path $Tools 'Bin\AddonBuilder\AddonBuilder.exe'
    if (!(Test-Path -LiteralPath $taskBuilder)) { throw "AddonBuilder not found: $taskBuilder" }
    $taskInclude = Join-Path $taskBuild 'include.txt'
    [IO.File]::WriteAllText($taskInclude,'*.c;*.cpp;*.txt',[Text.Encoding]::ASCII)
    $taskTemp = Join-Path $taskBuild 'temp'
    [IO.Directory]::CreateDirectory($taskTemp) | Out-Null
    $taskOutput = & $taskBuilder $taskAddon (Join-Path $taskPackage 'addons') '-packonly' '-prefix=mbs' ('-project='+$taskBuild) ('-temp='+$taskTemp) ('-include='+$taskInclude) ('-toolsDirectory='+$Tools) 2>&1
    $taskExit = $LASTEXITCODE
    $taskOutput | Set-Content -LiteralPath (Join-Path $taskBuild 'addon-builder.log') -Encoding UTF8
    if ($taskExit -ne 0 -or ($taskOutput -match '\[ERROR\]')) { throw "Build failed; inspect $taskBuild\addon-builder.log" }
    if (!(Test-Path -LiteralPath (Join-Path $taskPackage 'addons\mbs.pbo'))) { throw 'AddonBuilder did not produce mbs.pbo.' }
}
[pscustomobject]@{Status= $(if ($Pack) {'PACKED'} else {'SOURCE_PACKAGE_PREPARED'});Package=$taskPackage;PBOBuilt=[bool]$Pack} | ConvertTo-Json
