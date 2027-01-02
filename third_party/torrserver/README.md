# TorrServer Lite (для «Решала ТВ»)

Облегчённая сборка [YouROK/TorrServer](https://github.com/YouROK/TorrServer) версии **`MatriX.153`** под лицензией **GPL-3.0**.

## Что изменено (`reshala-lite.patch`)

Вся торрент-логика (`github.com/tsynik/torrent`, скользящий кэш `torrstor` в памяти и на диске, база `bbolt`, предзагрузка и отдача видео с `Range`) оставлена без изменений.

Вырезаны неиспользуемые в локальном режиме подсистемы и их зависимости:
- встроенный веб-интерфейс (`server/web/pages`), Swagger UI (`server/docs`, `swaggo`);
- DLNA (`server/dlna`, `anacrolix/dms`), Bonjour/mDNS (`server/bonjour`);
- поиск RuTor (`server/rutor`), Torznab (`server/torznab`), TMDB (`server/web/api/tmdb.go`);
- Telegram-бот (`server/tgbot`), MCP (`server/mcp`), MSX (`server/web/msx`);
- FUSE (`server/torrfs/fuse`), WebDAV (`server/torrfs/webdav`), GStreamer (`server/gstreamer`), ffprobe (`server/ffprobe`);
- встроенный HTTPS/SSL (`server/web/sslcerts`, `https_redirect.go`, `ssl_api.go`), WAF (`server/web/waf`), HTTP Basic Auth (`server/web/auth`), автонаблюдение каталога (`fsnotify`) и открытие браузера (`pkg/browser`);
- фреймворк `gin` и его кодеки (`ugorji`, `mongo-driver`, `validator`, `go-yaml`, `go-toml`, `protobuf`) заменены на стандартный `net/http` (`http.ServeMux`) для пяти используемых локальных маршрутов: `GET /echo`, `POST /settings`, `POST /torrents`, `POST /cache`, `GET|HEAD /stream` и `GET|HEAD /stream/*`.

## Как пересобрать из исходников

Требования:
- Go 1.25+ (`go`)
- Android NDK r29 (`29.0.14206865`, clang API 24 для `armeabi-v7a` и `arm64-v8a`)

Шаги (или запустить `bash tools/build-torrserver.sh`):

```bash
git clone --depth 1 --branch MatriX.153 https://github.com/YouROK/TorrServer.git torrserver-src
cd torrserver-src
git apply /path/to/reshala-lite.patch
cd server

# arm64-v8a (16 KB page alignment)
GOOS=android GOARCH=arm64 CGO_ENABLED=1 \
  CC="$NDK/toolchains/llvm/prebuilt/<host>/bin/aarch64-linux-android24-clang" \
  CGO_LDFLAGS="-Wl,-z,max-page-size=16384" \
  go build -tags=nosqlite -trimpath -ldflags='-s -w -buildid= -checklinkname=0' -o libtorrserver-arm64.so ./cmd

# armeabi-v7a
GOOS=android GOARCH=arm GOARM=7 CGO_ENABLED=1 \
  CC="$NDK/toolchains/llvm/prebuilt/<host>/bin/armv7a-linux-androideabi24-clang" \
  go build -tags=nosqlite -trimpath -ldflags='-s -w -buildid= -checklinkname=0' -o libtorrserver-armv7.so ./cmd
```

## Лицензия

Исходный код `YouROK/TorrServer` и патч `reshala-lite.patch` распространяются под лицензией **GNU General Public License v3.0 (GPL-3.0)** (оригинальный текст лицензии — в репозитории `YouROK/TorrServer`, файл `LICENSE`).
