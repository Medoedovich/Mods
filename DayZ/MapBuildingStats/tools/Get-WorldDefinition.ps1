[CmdletBinding()]
param([ValidateSet('chernarusplus','enoch','sakhal','nasdara')][string]$World='chernarusplus')
$ErrorActionPreference='Stop'
$taskProject=Split-Path -Parent $PSScriptRoot
$taskWorlds=Get-Content -LiteralPath (Join-Path $taskProject 'catalog\worlds.json') -Raw | ConvertFrom-Json
$taskWorldMatch=@($taskWorlds | Where-Object World -eq $World)
if ($taskWorldMatch.Count -ne 1) {throw "Missing or ambiguous world definition: $World"}
$taskWorldMatch[0]
