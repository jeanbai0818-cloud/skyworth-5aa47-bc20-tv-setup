#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
ADB_PORT=$(printenv ADB_SERVER_PORT 2>/dev/null || true)
TV_SERIAL=$(printenv TV_SERIAL 2>/dev/null || true)

if [ -z "$ADB_PORT" ]; then ADB_PORT=5038; fi
if [ -z "$TV_SERIAL" ]; then TV_SERIAL=192.168.1.6:5555; fi

if ! adb -P "$ADB_PORT" -s "$TV_SERIAL" get-state >/dev/null 2>&1; then
  echo "电视未连接或尚未授权：$TV_SERIAL" >&2
  echo "先开启电视 ADB、允许 RSA 授权，再运行 adb -P $ADB_PORT connect $TV_SERIAL" >&2
  exit 1
fi

install_apk() {
  adb -P "$ADB_PORT" -s "$TV_SERIAL" install -r "$ROOT/packages/$1"
}

# Google 基础组件先于 Play Store；重装 Play Store 可让系统重新授予 GSF 权限。
install_apk GoogleAccountManager-7.1.2.apk
install_apk GoogleServicesFramework-8.0.0.apk
install_apk GooglePlayServices-26.50.31-armv7.apk
install_apk GooglePlayStore-53.4.17-multiarch.apk
install_apk DiPlay-0.2.23.apk
install_apk FlClash-0.9.7-armv7.apk
install_apk FNTV-1.5.2.apk

echo "安装命令已完成。可用 dumpsys package <包名> 核对版本与 installed=true。"
