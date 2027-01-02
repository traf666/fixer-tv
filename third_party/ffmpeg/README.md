# FFmpeg (LGPL-2.1, для «Решала ТВ» / Fixer TV)

Статическая сборка немодифицированных исходников [FFmpeg](https://git.ffmpeg.org/ffmpeg.git) ветки **`release/6.0`** под лицензией **GNU Lesser General Public License v2.1 (LGPL-2.1)** (`--disable-gpl`, без `--enable-nonfree`, без сетевых протоколов).

Исходный код FFmpeg не патчится — воспроизводимость обеспечивается точной конфигурацией декодеров, демуксеров, парсеров и фильтров битового потока в [`codecs.env`](codecs.env) и скрипте [`build-ffmpeg-lgpl.sh`](build-ffmpeg-lgpl.sh).

## Что включено

- **Аудиодекодеры:** `ac3`, `eac3`, `dca`, `truehd`, `mlp`, `flac`, `alac`, `opus`, `vorbis`, `mp3`, `mp2`, `mp1`, `aac`, `aac_latm`, `pcm_mulaw`, `pcm_alaw`, `amrnb`, `amrwb`, `wmav1`, `wmav2`, `wmapro`, `wmavoice`, `wmalossless`, `cook`, `ra_144`, `ra_288`, `sipr`, `nellymoser`, `adpcm_ms`, `adpcm_ima_wav`, `adpcm_swf`.
- **Программные видеодекодеры (резерв и редкие форматы):** `mpeg4`, `msmpeg4v1`, `msmpeg4v2`, `msmpeg4v3`, `mpeg1video`, `mpeg2video`, `wmv1`, `wmv2`, `wmv3`, `vc1`, `rv10`, `rv20`, `rv30`, `rv40`, `flv`, `vp6`, `vp6f`, `vp6a`, `mjpeg`, `h263`, `h263i`, `h263p`, `h264`.
- **Запасные демуксеры:** `mpegts`, `mpegps`, `avi`, `asf`, `rm`, `flv`, `matroska`, `mov`, `ogg`, `mpegvideo`, `h264`, `hevc`, `m4v`, `ac3`, `eac3`, `dts`, `truehd`, `aac`, `loas`, `mp3`.
- **Парсеры и BSF:** перечислены в [`codecs.env`](codecs.env).
- **Отключено:** все GPL/nonfree компоненты (`--disable-gpl`), сетевые протоколы (`--disable-network --disable-protocols`), CLI-программы, `avdevice`, `postproc`, `avfilter`, `vulkan`, `v4l2-m2m`.

## Как пересобрать из исходников

Требования:
- Android NDK r29 (`29.0.14206865`, clang API 24 для `armeabi-v7a` и `arm64-v8a`)
- `git`, `make` (Linux или macOS)

Запуск:

```bash
ANDROID_NDK_HOME=/path/to/android-ndk-r29 bash build-ffmpeg-lgpl.sh ./ffmpeg-src
```

Скрипт клонирует `https://git.ffmpeg.org/ffmpeg.git` (`release/6.0`), проверяет строку `License: LGPL version 2.1` в выводе `./configure` для обеих архитектур (`armeabi-v7a` и `arm64-v8a` с выравниванием страниц `16 KB`) и собирает статические библиотеки `libavcodec.a`, `libavformat.a`, `libswscale.a`, `libswresample.a`, `libavutil.a` в `./ffmpeg-src/android-libs/<abi>/`.

## Лицензия

Исходный код FFmpeg распространяется под лицензией **GNU Lesser General Public License v2.1 (LGPL-2.1)** (текст лицензии — файл `COPYING.LGPLv2.1` в репозитории `https://git.ffmpeg.org/ffmpeg.git`).
