#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
REPO=jeanbai0818-cloud/skyworth-5aa47-bc20-tv-setup
TAG=v1.0.0
TMPDIR_VALUE=$(printenv TMPDIR 2>/dev/null || true)
if [ -z "$TMPDIR_VALUE" ]; then TMPDIR_VALUE=/tmp; fi
PARTS_DIR=$(mktemp -d "$TMPDIR_VALUE/skyworth-release-parts.XXXXXX")
trap 'rm -rf "$PARTS_DIR"' EXIT HUP INT TERM

gh release download "$TAG" --repo "$REPO" --pattern '*.part*' --dir "$PARTS_DIR"

reassemble() {
  name=$1
  output="$ROOT/packages/$name"
  cat "$PARTS_DIR/$name.part"* > "$output"
}

reassemble DiPlay-0.2.23.apk
reassemble FNTV-1.5.2.apk
reassemble FlClash-0.9.7-armv7.apk
reassemble GoogleAccountManager-7.1.2.apk
reassemble GooglePlayServices-26.50.31-armv7.apk
reassemble GooglePlayStore-53.4.17-multiarch.apk
reassemble GoogleServicesFramework-8.0.0.apk
reassemble GoogleServicesFramework-9-28-DO-NOT-INSTALL.apk

(
  cd "$ROOT/packages"
  shasum -a 256 -c "$ROOT/SHA256SUMS"
)
