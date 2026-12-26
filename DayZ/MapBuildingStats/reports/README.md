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

A separate [ChernarusPlus native map scan and CE comparison (Russian)](map-chernarusplus/REPORT.ru.md) is available. Livonia, Sakhal and Nasdara have CE reports only at this stage.

For ChernarusPlus, there is also a [grouped list of map classes with no CE placements](map-chernarusplus/REPORT-NO-CE.en.md): **155 classes, 6,782 objects**, with a [grouped CSV](map-chernarusplus/classes-without-ce.en.csv). The filter selects classes with zero entries in mapgrouppos.xml; it does not establish whether a prototype exists or whether the model is suitable for additional loot.

[Project and usage](../README.md) · [License and attribution](../LICENSE.md)
