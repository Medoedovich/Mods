# 1.1.0 release validation and publication

**Published and downloaded files verified on 30 December 2026.** All **17 files** from original Workshop item **3839146464** match the validated candidate by SHA-256, including the PBO, launcher and manifest. Both `mod.cpp` and the release manifest declare **1.1.0**. Installed and locally latest Steam content manifests are **5128281062625025238**. [Full delivery comparison](workshop-1.1.0-delivery-validation.json), [upload confirmation](workshop-1.1.0-upload-confirmation.json). `dist` contains the same files; all 17 previous 1.0.0 files were backed up and their hashes verified before replacement. The earlier accidental item 3866436802 was deleted, confirmed by the Steam log. The 1.1.0 sources, documentation and verified distribution were [pushed to GitHub](https://github.com/Medoedovich/Mods/commit/a4220f34e1b5a0ff586d37091c76d299facc699f); a fresh fetch confirmed all 177 project blobs, including all 17 package files. [GitHub verification record](github-1.1.0-publication.json). The [Discord draft](../workshop/discord-update-1.1.0.en.md) is prepared; no announcement was sent by the assistant. [Publication record](../workshop/publication-1.1.0.json), [artifact record](release-1.1.0-preparation.json).

The update adds optional standard-anchor loot filtering, Ctrl+S, anchor-based default project names, reliable project-list selection, opening by double left click, and a five-second startup duck in the lower-right sidebar. Project format remains version 1. A copy of the author's public-version shed project opened with all four item classes, positions and angles preserved; the original JSON checksum stayed unchanged.

## Packaged checks

Official Addon Builder produced the PBO, and BankRev checked its prefix and required entries. Both languages ran the exact same candidate installed into a path containing spaces, through Windows PowerShell launcher preflight, without file patching. Runtime: DayZDiag **1.30.164484**.

| Language | Native assertions | Required feature assertions | Localization keys | Parsed XML exports |
| --- | ---: | ---: | ---: | ---: |
| Russian | 689 | 299 | 415 | 6 |
| English | 689 | 299 | 415 | 6 |

Both native runs reached PASS and REVIEW_READY. All **17 delivered files** match both tested installations and the independently hashed archive entries. The current addon sources match the build snapshot. These are retained-client runs; clean shutdown is not claimed. [Russian report](release-1.1.0-russian.json), [English report](release-1.1.0-english.json).

- PBO SHA-256: `89AC6C34A6D7BDF5440E204402793DDDC050124039B3CB37A9178E8F4B865290`
- ZIP SHA-256: `80DAD685703443DE7DAE0CFF680705E57B2EDE59A27891C99BC2CB2C8834F7F3`

The full suite covers catalog/search, reference eligibility, project IO, selected rows, double-click events including a trailing native click, numeric input, backups, unsaved changes, Undo/Redo, item creation/deletion, anchor replacement, camera, Gizmo, viewport boundaries, previews and XML. The filter uses the union of ordinary Tier1–Tier4 on the source map; it is not an exact simulation of a particular map location's CE spawns.

## Author checks and upload

The author confirmed actual double-click opening and, on **30 December 2026**, physical Ctrl+S operation in the verified 1.1.0 packaged editor. Its native log records the initial Save dialog, QuickSaveProject writing the same file, and subsequent project reopening. Saved item data differs from the previous-version backup. See [author confirmation and native evidence](ctrl-s-author-validation.json). The final candidate adds only the startup overlay; [source comparison](ctrl-s-unchanged-save-path.json) verifies that project IO and keyboard-routing implementations match the author-tested candidate, and both complete packaged suites were rerun. The physical Ctrl+S confirmation is carried forward for the unchanged save implementation. All required technical release checks, original-item upload and downloaded-file verification are complete. Runtime was not repeated for the downloaded copy because all 17 files match the already tested candidate. Visual inspection remains author-controlled.

1. Publisher content folder: `build/20261230-152613-634/@ProxyPlacementTool`, relative to the project root.
2. Archive: `ProxyPlacementTool/release/artifacts/ProxyPlacementTool-1.1.0-20261230-152613-634.zip`, relative to the DayZ workspace.
3. Update existing Workshop item **3839146464** and keep **Test Range 3826868718** as its dependency. The existing 1.0 cover and example images can be retained.
4. The author manually updated the intended Workshop item. After restarting Steam, all 17 downloaded files matched this tested candidate; delivery is verified. Public description, Change Notes and cover were not independently checked. See [PUBLICATION.md](../PUBLICATION.md).
5. Announce the version manually in Discord with the changes, Workshop link and screenshots when available.

**1.1.0 опубликована и скачанные файлы сверены 30 декабря 2026.** По 689 проверок на русском и английском, 415 ключей локализации. Двойной щелчок и Ctrl+S подтверждены автором. После перезапуска Steam все 17 файлов исходного мода 3839146464 совпали с проверенной сборкой; установлен манифест 5128281062625025238. `dist` обновлён до тех же файлов; прежняя 1.0.0 сохранена с проверкой хешей. Скачанную копию повторно в игре не запускали, так как её файлы совпадают с уже проверенной сборкой.

## Startup duck

Kitka's duck and the requested text appear once after the editor becomes ready and active, for a configured 5000 ms, inside the bottom-right sidebar. The overlay and its children ignore pointer input. Its position follows the sidebar and window size. Ctrl+Alt+F11 replays it for author review; ordinary F11 retains diagnostics.

In an ordinary unpacked preview, native logs recorded one display/hide cycle lasting **5001 ms**, entirely inside the right sidebar at 3440 x 1440. [Timing and geometry observation](quack-startup-validation.json). Both packaged full-suite runs also loaded and displayed the overlay successfully. Their heavy scripted assertions delayed frame processing, so their hide callbacks occurred after about 6 seconds; these are not ordinary-editing timing measurements. Pixel-level visual approval remains with the author.
