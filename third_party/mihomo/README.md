# mihomo Lite (для «Решала ТВ»)

Облегчённая сборка [MetaCubeX/mihomo](https://github.com/MetaCubeX/mihomo) версии **`v1.19.36`** под лицензией **GPL-3.0**.

## Что изменено (`reshala-lite.patch`)

Полностью сохранена клиентская прокси- и DNS-логика:
- исходящие протоколы: `vless` (Reality, `X25519MLKEM768`, Vision, `tcp`/`raw`/`http`/`h2`/`ws`/`httpupgrade`/`grpc`/`xhttp`), `vmess`, `trojan`, `ss` (`obfs`, `v2ray-plugin`, `gost-plugin`, `shadow-tls`), `ssr`, `hysteria`, `hysteria2`, `tuic`, `anytls`, `socks5`, `http`, `direct`, `dns`, `reject` + `smux` + `uTLS`;
- `proxy-providers` (`type: file`, `exclude-type`, `filter`, `health-check`, парсер Clash YAML / URI / Base64) и `proxy-groups` (`select`, `empty-fallback: REJECT` и др.);
- локальные входящие слушатели `mixed` (HTTP + SOCKS5 TCP/UDP), `socks`, `http` и `listeners`;
- правила маршрутизации `DOMAIN`, `DOMAIN-SUFFIX`, `DOMAIN-KEYWORD`, `DOMAIN-REGEX`, `DOMAIN-WILDCARD`, `IP-CIDR`/`IP-CIDR6`, `SRC-IP-CIDR`, `IP-SUFFIX`, порты, `NETWORK`, `UID`, `IN-*`, `SUB-RULE`, `AND`/`OR`/`NOT`, `MATCH`;
- DNS (`redir-host`, DoH/UDP, `default-nameserver`, `nameserver`, `proxy-server-nameserver`, `proxy-server-nameserver-policy`, `fallback`, `direct-nameserver`);
- REST API внешнего контроллера (`/version`, `/configs`, `/proxies`, `/group`, `/rules`, `/connections`, `/providers/proxies`, `/cache`, `/dns`, авторизация `secret`).

Вырезаны неиспользуемые в локальном режиме подсистемы и тяжёлые зависимости:
- build-теги: без `with_gvisor`, с `-tags "no_tailscale,no_easytier,no_zerotier,no_naive,no_fake_tcp"` (без `with_low_memory`, чтобы не уменьшать размер буфера передачи);
- неиспользуемые исходящие протоколы: `wireguard`, `snell`, `shadowquic`, `gost-relay`, `rematch`, `ssh`, `mieru`, `sudoku`, `masque`, `trusttunnel`, `openvpn` и плагин `kcptun` у `ss`;
- серверные входящие протоколы (кроме `mixed`/`socks`/`http`): `tun`, `tproxy`, `redir`, `tunnel`, `shadowsocks`, `snell`, `vmess`, `vless`, `trojan`, `hysteria2`, `hysteria2-realm`, `tuic`, `shadowquic`, `anytls`, `mieru`, `sudoku`, `trusttunnel`, `naive`;
- утилиты CLI и прочее: `yq`, `age`, `generator`, `convert-ruleset`, `geodata`/`mmdb`/`GEOSITE`/`GEOIP`/`IP-ASN`/`RULE-SET`/`PROCESS-*`, `sniffer`, `updater`/`sevenzip`, `/debug` (`pprof`), `/upgrade`, `/storage`, `/doh`, `bbolt`/`msgpack` в `cachefile` (заменены на in-memory заглушку);
- в `transport/vless/conn.go` используется встроенный ручной сериализатор `WriteAddons`/`ReadAddons` (`addons.go`), что убирает зависимость `google.golang.org/protobuf`.

## Как пересобрать из исходников

Требования:
- Go 1.25+ (`go`)
- Android NDK r29 (`29.0.14206865`, clang API 24 для `armeabi-v7a` и `arm64-v8a`)
- Системный набор корневых сертификатов CA (для встраивания в `component/ca/ca-certificates.crt`, аналогично официальному CI `MetaCubeX/mihomo`)

Шаги (или запустить `bash tools/build-mihomo.sh`):

```bash
git clone --depth 1 --branch v1.19.36 https://github.com/MetaCubeX/mihomo.git mihomo-src
cd mihomo-src
git apply /path/to/reshala-lite.patch

# Встроить корневые CA-сертификаты (Linux: /etc/ssl/certs/ca-certificates.crt;
# macOS: security find-certificate -a -p /System/Library/Keychains/SystemRootCertificates.keychain)
cp -f /etc/ssl/certs/ca-certificates.crt component/ca/ca-certificates.crt

TAGS="no_tailscale,no_easytier,no_zerotier,no_naive,no_fake_tcp"
LDFLAGS='-X "github.com/metacubex/mihomo/constant.Version=v1.19.36" -s -w -buildid='

# arm64-v8a (16 KB page alignment)
GOOS=android GOARCH=arm64 CGO_ENABLED=1 \
  CC="$NDK/toolchains/llvm/prebuilt/<host>/bin/aarch64-linux-android24-clang" \
  CGO_LDFLAGS="-Wl,-z,max-page-size=16384" \
  go build -tags "$TAGS" -trimpath -ldflags "$LDFLAGS" -o libkanal-arm64.so .

# armeabi-v7a
GOOS=android GOARCH=arm GOARM=7 CGO_ENABLED=1 \
  CC="$NDK/toolchains/llvm/prebuilt/<host>/bin/armv7a-linux-androideabi24-clang" \
  go build -tags "$TAGS" -trimpath -ldflags "$LDFLAGS" -o libkanal-armv7.so .
```

## Лицензия

Исходный код `MetaCubeX/mihomo` и патч `reshala-lite.patch` распространяются под лицензией **GNU General Public License v3.0 (GPL-3.0)** (оригинальный текст лицензии — в репозитории `MetaCubeX/mihomo`, файл `LICENSE`).
