# Сторонние открытые модули («Решала ТВ» / Fixer TV)

В этой папке собраны **только** открытые патчи, конфигурации и инструкции пересборки трёх сторонних свободных компонентов, входящих в установочный файл «Решала ТВ» (`armeabi-v7a` и `arm64-v8a`):

| Модуль | Исходный проект | Версия / ветка | Лицензия | Содержимое |
| :--- | :--- | :--- | :--- | :--- |
| **FFmpeg** | [FFmpeg](https://git.ffmpeg.org/ffmpeg.git) | `release/6.0` | **LGPL-2.1** | [ffmpeg/README.md](ffmpeg/README.md), [ffmpeg/codecs.env](ffmpeg/codecs.env), [ffmpeg/build-ffmpeg-lgpl.sh](ffmpeg/build-ffmpeg-lgpl.sh) |
| **TorrServer Lite** | [YouROK/TorrServer](https://github.com/YouROK/TorrServer) | `MatriX.153` | **GPL-3.0** | [torrserver/README.md](torrserver/README.md), [torrserver/reshala-lite.patch](torrserver/reshala-lite.patch) |
| **mihomo Lite** | [MetaCubeX/mihomo](https://github.com/MetaCubeX/mihomo) | `v1.19.36` | **GPL-3.0** | [mihomo/README.md](mihomo/README.md), [mihomo/reshala-lite.patch](mihomo/reshala-lite.patch) |

Сама программа «Решала ТВ» (Fixer TV) распространяется на условиях собственного лицензионного соглашения; открытые лицензии выше действуют строго для соответствующих сторонних компонентов.
