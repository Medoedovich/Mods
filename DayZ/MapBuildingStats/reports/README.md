# DayZ CE placement frequency by map

English reports for prioritising loot-layout work, grouped in the same way as Proxy Placement Tool. Exact classnames and colour/damage variants remain separate; classes are sorted by descending count within each group.

| Map | CE placements | Exact classnames | Final groups | English report | Grouped CSV |
|---|---:|---:|---:|---|---|
| ChernarusPlus | 11,679 | 269 | 60 | [Report](ce-chernarusplus/REPORT-GROUPED.en.md) | [CSV](ce-chernarusplus/classnames-grouped.en.csv) |
| Livonia (Enoch) | 5,753 | 240 | 46 | [Report](ce-enoch/REPORT-GROUPED.en.md) | [CSV](ce-enoch/classnames-grouped.en.csv) |
| Sakhal | 8,332 | 304 | 53 | [Report](ce-sakhal/REPORT-GROUPED.en.md) | [CSV](ce-sakhal/classnames-grouped.en.csv) |
| Nasdara | 13,937 | 312 | 55 | [Report](ce-nasdara/REPORT-GROUPED.en.md) | [CSV](ce-nasdara/classnames-grouped.en.csv) |

**Scope:** counts are registered static Central Economy group placements from each map's official `mapgrouppos.xml`. They are not a census of every building, loot-point counts or item-spawn totals. Buildings absent from these files may still exist on the terrain, and some groups represent wrecks, containers, sheds or other loot objects.

The source is [Bohemia Interactive's DayZ Central Economy repository](https://github.com/BohemiaInteractive/DayZ-Central-Economy). Source XML snapshots, SHA-256 checksums, model paths and grouping metadata are included with each dataset. Grouped totals preserve every input entry; duplicates, if present, are reported and not silently removed. The grouping rules pass 43 editor reference checks for each map.

These are official source snapshots processed on 26 December 2026. A game version cannot be established from these XML files alone.

Nasdara's source contains one exact duplicate placement record; it remains included in the 13,937-entry total. The per-map metadata records this explicitly.

## Native map audits and classes without CE

These lists come from independent scans of each loaded terrain, compared with CE captured from the installed game. The no-CE filter selects whole classes with `MapCount > 0` and `CECount = 0`. It does not establish whether a prototype exists or whether a model is suitable for additional loot.

| Map | Retained map objects | No-CE classes | Objects in no-CE classes | No-CE groups | English no-CE list | Grouped CSV | Map audit (Russian) |
|---|---:|---:|---:|---:|---|---|---|
| ChernarusPlus | 18,461 | 155 | 6,782 | 27 | [List](map-chernarusplus/REPORT-NO-CE.en.md) | [CSV](map-chernarusplus/classes-without-ce.en.csv) | [Audit](map-chernarusplus/REPORT.ru.md) |
| Livonia (Enoch) | 8,526 | 93 | 2,773 | 22 | [List](map-enoch/REPORT-NO-CE.en.md) | [CSV](map-enoch/classes-without-ce.en.csv) | [Audit](map-enoch/REPORT.ru.md) |
| Sakhal | 11,364 | 137 | 3,032 | 26 | [List](map-sakhal/REPORT-NO-CE.en.md) | [CSV](map-sakhal/classes-without-ce.en.csv) | [Audit](map-sakhal/REPORT.ru.md) |
| Nasdara | 22,887 | 197 | 8,950 | 35 | [List](map-nasdara/REPORT-NO-CE.en.md) | [CSV](map-nasdara/classes-without-ce.en.csv) | [Audit](map-nasdara/REPORT.ru.md) |

DayZDiag version: **1.30.164484.93**. Every retained classname/model/position instance matches between two full-terrain grids, and all registered CE positions and class placement counts match their map objects on all four maps. The captured installed-game CE XML snapshots match the separate official reference snapshots.

Livonia's raw passes contain one and two instances of a script-created water-plane helper. That named class is excluded under the explicit [scan policy](../catalog/scan-exclusions.json), with [raw excluded instances](map-enoch/scan-exclusions.csv) and both raw hashes/counts preserved in its audit. Every remaining object matches; unfiltered raw equality is not claimed for Livonia. Sakhal and Nasdara raw typed-object passes match without exclusions.

The engine family Building/House also includes lamps, gates and stream segments. Unnamed structure models and internal proxies are outside these exact-class lists. The original ChernarusPlus audit retains its historical collector revision; the newer collector includes structures resource families when counting unnamed models on the other terrains.

[Project and usage](../README.md) · [License and attribution](../LICENSE.md)
