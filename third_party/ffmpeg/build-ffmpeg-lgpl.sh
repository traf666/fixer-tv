#!/bin/bash
# Автономная пересборка статических библиотек FFmpeg (строго LGPL-2.1) для Android (armeabi-v7a, arm64-v8a).
# Использование:
#   ANDROID_NDK_HOME=/path/to/android-ndk-r29 bash build-ffmpeg-lgpl.sh [FFMPEG_SRC_DIR]
set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=codecs.env
. "$SCRIPT_DIR/codecs.env"

NDK="${ANDROID_NDK_HOME:?Укажите путь к Android NDK r29 в ANDROID_NDK_HOME}"
HOST_OS="$(uname -s)"
case "$HOST_OS" in
  Darwin) HOST_TAG="darwin-x86_64" ;;
  Linux)  HOST_TAG="linux-x86_64" ;;
  *) echo "Неподдерживаемая ОС: $HOST_OS" >&2; exit 1 ;;
esac
TC="$NDK/toolchains/llvm/prebuilt/$HOST_TAG/bin"
[ -d "$TC" ] || { echo "ОШИБКА: не найден toolchain NDK: $TC" >&2; exit 1; }

SRC="${1:-$PWD/ffmpeg-src}"
API="${ANDROID_API:-24}"
JOBS="$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 4)"

if [ ! -d "$SRC/.git" ]; then
  git clone --depth 1 --branch "$FFMPEG_BRANCH" https://git.ffmpeg.org/ffmpeg.git "$SRC"
fi

OPTS="--target-os=android --enable-static --disable-shared --disable-gpl --disable-doc --disable-programs --disable-everything
  --disable-network --disable-protocols --disable-avdevice --disable-postproc --disable-avfilter --disable-symver
  --enable-avformat --enable-swscale --enable-swresample --enable-zlib
  --extra-ldexeflags=-pie --disable-v4l2-m2m --disable-vulkan --disable-debug"

PM="-ffile-prefix-map=$SRC=. -fdebug-prefix-map=$SRC=. -ffunction-sections -fdata-sections"

for d in $AUDIO_DECODERS $VIDEO_DECODERS; do OPTS="$OPTS --enable-decoder=$d"; done
for d in $DEMUXERS; do OPTS="$OPTS --enable-demuxer=$d"; done
for p in $PARSERS; do OPTS="$OPTS --enable-parser=$p"; done
for b in $BSFS; do OPTS="$OPTS --enable-bsf=$b"; done

cd "$SRC"
build_abi() { # abi arch cpu prefix cflags ldflags
  local cfg_log
  cfg_log="$(mktemp)"
  trap 'rm -f "$cfg_log"' RETURN
  ./configure --libdir="android-libs/$1" --arch="$2" --cpu="$3" --cross-prefix="$TC/$4-" \
    --nm="$TC/llvm-nm" --ar="$TC/llvm-ar" --ranlib="$TC/llvm-ranlib" --strip="$TC/llvm-strip" \
    --extra-cflags="$5 $PM" --extra-ldflags="$6" $OPTS | tee "$cfg_log"
  if ! grep -q "License: LGPL version 2.1" "$cfg_log"; then
    echo "ОШИБКА: сборка FFmpeg $1 не под LGPL-2.1!" >&2
    exit 1
  fi
  make -j"$JOBS" && make install-libs && make clean
}

build_abi armeabi-v7a arm armv7-a "armv7a-linux-androideabi$API" "-march=armv7-a -mfloat-abi=softfp" "-Wl,--fix-cortex-a8"
build_abi arm64-v8a aarch64 armv8-a "aarch64-linux-android$API" "" "-Wl,-z,max-page-size=16384"
ls -la "$SRC"/android-libs/*/
