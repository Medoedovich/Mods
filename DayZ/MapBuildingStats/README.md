# Map Building Stats

Standalone DayZ mod sources and offline tools for ChernarusPlus building/loot-layout priorities. By [Medoedovich](https://github.com/Medoedovich). [По-русски](README.ru.md).

The project has two independent inputs: official Central Economy group positions and a native scan of the installed terrain. It does not depend on Proxy Placement Tool; the same catalog grouping rules are bundled for consistent reports.

## Reports

| Dataset | Instances | Exact classnames | Report |
|---|---:|---:|---|
| Registered static CE groups | 11,679 | 269 | [Grouped CE ranking](reports/ce-chernarusplus/REPORT-GROUPED.en.md) |
| Engine-queryable Building/House objects | 18,461 | 424 | [Map scan and CE comparison](reports/map-chernarusplus/REPORT.ru.md) |

The native scan was verified on DayZDiag **1.30.164484.93** on 26 December 2026. Two full-terrain grids, 512 m and 384 m with reverse traversal, returned identical classname/model/position multisets. All 11,679 CE positions matched one native object of the same class within 1 m. All 269 CE classes had matching placement counts. The remaining 6,782 typed objects belong to 155 classes with no CE entry.

**This is a consistency audit, not proof that every building has loot.** Building/House is a broad engine family which also includes lamps, gates and stream segments. Missing CE registration can be intentional. Another 317,947 unnamed base-structure objects were counted separately by model; they are not assigned guessed classnames. Internal proxies and objects unavailable through the query API are outside the proven scope.

Useful exports: [CE classes in English](reports/ce-chernarusplus/classnames-grouped.en.csv), [map classes](reports/map-chernarusplus/classnames-grouped.csv), [per-class comparison](reports/map-chernarusplus/ce-comparison.csv), [map positions without CE](reports/map-chernarusplus/map-without-ce.csv), [unnamed structure models](reports/map-chernarusplus/unnamed-structures.csv).

## Count CE groups without running DayZ

Requires PowerShell 7. Run from this directory:

```powershell
.\tools\New-CEReport.ps1
```

Use `-InputFile` for another ChernarusPlus `mapgrouppos.xml` and `-OutputDirectory` for a different destination. Exact classnames and their variants remain separate. The bundled snapshot supplies catalog groups; no game, editor installation or network request is needed for this report.

Both English and Russian grouped reports are generated. To generate only the English grouped output from an existing report directory, run `tools/New-GroupedCEReport.ps1 -Language English`.

## Scan the installed terrain without packing a PBO

Requires DayZDiag and ChernarusPlus. Save and close any existing DayZ scene first; the launcher never closes one for you.

```powershell
.\tools\Start-Scan.ps1 -GameDirectory 'D:\SteamLibrary\steamapps\common\DayZ'
```

This creates an isolated unpacked mission and profile in `runs/`. It connects no extra mods, creates no buildings and starts no CE hive. Wait for `COMPLETE` in both `profiles/MapBuildingStats/pass*/scan.json` files. Then:

```powershell
.\tools\New-Report.ps1
```

The latest run is recorded in `last-launch.json`. To rebuild map grouping from its actual model paths:

```powershell
$launch = Get-Content .\last-launch.json -Raw | ConvertFrom-Json
.\tools\Update-CatalogGroups.ps1 -NativeScanFile (Join-Path $launch.Profiles 'MapBuildingStats\pass1\scan.json')
.\tools\New-GroupedCEReport.ps1 -ReportDirectory (Join-Path $launch.Runtime 'reports') -Dataset MAP
```

The successful mission remains open for review. Raw profiles, logs and instance dumps stay local and are excluded from Git.

## Mod sources

`src/mbs/config.cpp` registers the independent Mission module. `MBSMission.c` starts the collector on ChernarusPlus; other worlds are rejected. The unpacked mission executes the same `MBSScan.c` core. Use a clean offline/test world for a vanilla census: objects added by a normal mission or other mods can otherwise enter the scan.

```powershell
.\tools\Build.ps1                         # prepare source package only
.\tools\Build.ps1 -Pack -Tools 'D:\SteamLibrary\steamapps\common\DayZ Tools'
```

The optional PBO build is explicit. No binary PBO or Workshop release is included in this initial source publication; the independent unpacked collector is the tested execution path.

## License and attribution

[ADPL-SA](LICENSE.md). Official CE input and game assets/data: Bohemia Interactive. Grouping rules, collector and reports: Medoedovich. No endorsement by Bohemia Interactive is implied. Game models, textures and terrain binaries are not redistributed.
