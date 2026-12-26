# Map Building Stats

Standalone DayZ mod sources and offline tools for building/loot-layout priorities on ChernarusPlus, Livonia, Sakhal and Nasdara. By [Medoedovich](https://github.com/Medoedovich). [По-русски](README.ru.md).

Central Economy rankings cover all four terrains. The independent native terrain scanner currently supports ChernarusPlus. The project does not depend on Proxy Placement Tool; the same catalog grouping rules are bundled for consistent reports.

## Reports

| Dataset | Instances | Exact classnames | Report |
|---|---:|---:|---|
| ChernarusPlus CE groups | 11,679 | 269 | [English report](reports/ce-chernarusplus/REPORT-GROUPED.en.md) |
| Livonia (Enoch) CE groups | 5,753 | 240 | [English report](reports/ce-enoch/REPORT-GROUPED.en.md) |
| Sakhal CE groups | 8,332 | 304 | [English report](reports/ce-sakhal/REPORT-GROUPED.en.md) |
| Nasdara CE groups | 13,937 | 312 | [English report](reports/ce-nasdara/REPORT-GROUPED.en.md) |
| ChernarusPlus Building/House objects | 18,461 | 424 | [Map scan and CE comparison](reports/map-chernarusplus/REPORT.ru.md) |
| ChernarusPlus classes with zero CE placements | 6,782 | 155 | [Grouped list](reports/map-chernarusplus/REPORT-NO-CE.en.md) |

For ChernarusPlus, the native scan was verified on DayZDiag **1.30.164484.93** on 26 December 2026. Two full-terrain grids, 512 m and 384 m with reverse traversal, returned identical classname/model/position multisets. All 11,679 CE positions matched one native object of the same class within 1 m. All 269 CE classes had matching placement counts. The remaining 6,782 typed objects belong to 155 classes with no CE entry. Livonia, Sakhal and Nasdara reports currently count official XML entries; no native census or CE-to-terrain comparison is claimed for those maps.

**This is a consistency audit, not proof that every building has loot.** Building/House is a broad engine family which also includes lamps, gates and stream segments. Missing CE registration can be intentional. Another 317,947 unnamed base-structure objects were counted separately by model; they are not assigned guessed classnames. Internal proxies and objects unavailable through the query API are outside the proven scope.

The [report index](reports/README.md) links all four English reports and their CSV downloads. ChernarusPlus audit exports: [map classes](reports/map-chernarusplus/classnames-grouped.csv), [per-class comparison](reports/map-chernarusplus/ce-comparison.csv), [map positions without CE](reports/map-chernarusplus/map-without-ce.csv), [unnamed structure models](reports/map-chernarusplus/unnamed-structures.csv).

For possible additional loot-layout work, the [classes without CE placements](reports/map-chernarusplus/REPORT-NO-CE.en.md) report selects whole classes with `MapCount > 0` and `CECount = 0`, grouped like the editor. It includes a [grouped English CSV](reports/map-chernarusplus/classes-without-ce.en.csv). Prototype definitions and loot suitability are not assessed by this filter.

## Count CE groups without running DayZ

Requires PowerShell 7. Run from this directory:

```powershell
.\tools\New-CEReport.ps1
# Other terrains:
.\tools\New-CEReport.ps1 -World enoch
.\tools\New-CEReport.ps1 -World sakhal
.\tools\New-CEReport.ps1 -World nasdara
```

`-World` selects the matching input XML, grouping snapshot, report directory and source URL; the default is `chernarusplus`. Use `-InputFile` for a custom XML for the selected world and `-OutputDirectory` for a different destination. Exact classnames and their variants remain separate. Bundled snapshots supply catalog groups; no game, editor installation or network request is needed for these reports.

Both English and Russian grouped reports are generated. To generate only the English grouped output from an existing report directory, run `tools/New-GroupedCEReport.ps1 -Language English`.

To rebuild a world's grouping snapshot from extracted game configurations, run `tools/Update-CatalogGroups.ps1 -World enoch -ConfigRoot 'X:\DayZModding\DZ'` (use `sakhal` or `nasdara` for the other terrains). Grouping reads model paths, including inherited models, and never derives placement counts from `CfgVehicles`.

## Scan the installed terrain without packing a PBO

Requires DayZDiag and ChernarusPlus. Save and close any existing DayZ scene first; the launcher never closes one for you.

```powershell
.\tools\Start-Scan.ps1 -GameDirectory 'D:\SteamLibrary\steamapps\common\DayZ'
```

This creates an isolated unpacked mission and profile in `runs/`. It connects no extra mods, creates no buildings and starts no CE hive. Wait for `COMPLETE` in both `profiles/MapBuildingStats/pass*/scan.json` files. Then:

```powershell
.\tools\New-Report.ps1
```

The map report also generates Russian and English lists of classes with no CE placements. To regenerate only those lists from an existing comparison, run `tools/New-GroupedCEReport.ps1 -Dataset MAP -WithoutCE` and add `-Language English` for the English version.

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
