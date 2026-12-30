# Правила публикации / Publication rules

## Русский

Автор и ответственный за публикации — **Medoedovich**.

- Тексты описаний, объявлений и заметок об обновлении автор оформляет и размещает вручную.
- Загрузку и обновление мода в Steam Workshop, публикацию релизов и объявлений автор выполняет вручную. Ассистент не запускает Publisher и не изменяет публичные страницы в рамках обычной подготовки версии.
- После публикации каждой новой версии автор вручную сообщает о релизе в Discord: указывает номер версии, прикладывает список изменений и скриншоты, если они есть. В сообщение добавляется ссылка на мод в Workshop.
- Ассистент готовит код, сборку, технические проверки и документацию проекта. Подготовка публикационного текста возможна по отдельной явной просьбе автора; готовый текст сам по себе не означает разрешения на публикацию.
- После ручной публикации автор присылает результат: ссылку, версию и при необходимости опубликованный текст. Ассистент использует эти данные для обновления записей проекта; подготовленный материал не считается опубликованным заранее.
- Изменения исходников и документации в GitHub выполняются по запросу автора. Это не даёт разрешения загружать мод в Workshop, создавать GitHub Release или публиковать объявления.
- При обычной разработке технические проверки выполняются на русском; английская версия проверяется перед релизом в Workshop. Визуальная проверка ассистентом — только по запросу автора; для самостоятельной проверки автор получает короткий чеклист. См. [порядок проверок](docs/VALIDATION.md).

Для следующего ручного обновления описания подготовлен [текст в Steam BBCode](workshop/description-1.0.0-draft.bbcode.txt): сначала ссылка на [русское описание и инструкцию](README-RU.md), затем английский текст без отдельного русского раздела. Это черновик; окончательный текст и его размещение остаются за автором.

`workshop/item.json` фиксирует публикацию 1.1.0 в исходном моде **3839146464** и успешную сверку всех **17 скачанных файлов** с проверенной сборкой 30 декабря 2026. Установлен манифест **5128281062625025238**. [Сверка файлов](docs/workshop-1.1.0-delivery-validation.json), [запись публикации](workshop/publication-1.1.0.json). В `dist` находятся те же файлы 1.1.0; прежняя 1.0.0 сохранена в резервной папке с проверкой хешей. Ошибочный дубликат 3866436802 удалён. [Change Notes](workshop/changenote-1.1.0.bbcode.txt) сохранены локально; публичный текст и обложка независимо не сверены. Исходники, документация и проверенный `dist` 1.1.0 отправлены в [GitHub](https://github.com/Medoedovich/Mods/commit/a4220f34e1b5a0ff586d37091c76d299facc699f): подтверждено совпадение 177 Git-объектов проекта и всех 17 файлов пакета. [Текст Discord](workshop/discord-update-1.1.0.en.md) подготовлен по запросу автора; отправка объявления пока не подтверждена. Историческая [запись 1.0.0](workshop/publication-1.0.0.json) сохранена.

## English

**Medoedovich** owns publication and release communication.

- The author manually prepares and posts descriptions, announcements and release notes.
- The author manually uploads and updates the Steam Workshop item and publishes releases and announcements. The assistant does not operate Publisher or edit public pages during routine release preparation.
- After publishing each new version, the author manually announces the release on Discord, including the version number, changelog and screenshots when available, plus a link to the Workshop item.
- The assistant prepares code, builds, technical validation and project documentation. Publication copy may be drafted when explicitly requested; a prepared draft does not authorize posting it.
- After publishing, the author sends the result: a link, version and, when needed, the posted text. The assistant uses that result to update project records. Prepared material must not be recorded as already published.
- Source and documentation changes may be committed to GitHub at the author's request. This does not authorize a Workshop upload, a GitHub Release or a public announcement.
- Routine technical checks use Russian; check English before a Workshop release. The assistant performs visual inspection only at the author's request and provides a short checklist for the author's own inspection. See the [validation workflow](docs/VALIDATION.md).

The [next Workshop description draft](workshop/description-1.0.0-draft.bbcode.txt) begins with a link to the Russian description and instructions, followed by English copy without a separate Russian section. The author controls the final text and posts it manually.

`workshop/item.json` records publication of 1.1.0 in original item **3839146464** and all **17 downloaded files** matching the validated candidate on 30 December 2026. Installed manifest: **5128281062625025238**. See [delivery verification](docs/workshop-1.1.0-delivery-validation.json) and [publication record](workshop/publication-1.1.0.json). `dist` contains the same 1.1.0 files; the previous 1.0.0 distribution was backed up with hash verification. The accidental duplicate 3866436802 was deleted. Supplied [Change Notes](workshop/changenote-1.1.0.bbcode.txt) are saved locally; public text and cover were not independently checked. The 1.1.0 sources, documentation and verified `dist` were pushed to [GitHub](https://github.com/Medoedovich/Mods/commit/a4220f34e1b5a0ff586d37091c76d299facc699f): all 177 project blobs and 17 package files were verified. The [Discord draft](workshop/discord-update-1.1.0.en.md) was prepared at the author request; posting is not confirmed. The historical [1.0.0 record](workshop/publication-1.0.0.json) is preserved.
