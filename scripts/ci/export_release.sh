#!/usr/bin/env bash
# Export Windows, Linux, and macOS release builds with Godot 4.8.
# This is the same script GitHub Actions runs. It does not publish a release.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

GODOT="${GODOT:-godot}"
DIST="${1:-dist}"
VERSION="${2:-dev}"
if [[ ! "$VERSION" =~ ^[A-Za-z0-9._+-]+$ ]]; then
  echo "Version must look like v0.1.0, got: $VERSION" >&2
  exit 1
fi
if [[ "$DIST" != /* ]]; then
  DIST="$ROOT/$DIST"
fi

WIN_ZIP="$DIST/bullets-and-ufo-${VERSION}-windows-x86_64.zip"
LIN_TAR="$DIST/bullets-and-ufo-${VERSION}-linux-x86_64.tar.gz"
MAC_ZIP="$DIST/bullets-and-ufo-${VERSION}-macos-universal.zip"
PKG_NAME="bullets-and-ufo-${VERSION}"

mkdir -p "$DIST" build/windows build/linux build/macos

# The Git editor plugin has no exported runtime library. Leaving it in the
# project makes the shipped game print a GDExtension error on startup.
restore_addons() {
  if [[ -d "$ROOT/.ci-addons" ]]; then
    rm -rf "$ROOT/addons"
    mv "$ROOT/.ci-addons" "$ROOT/addons"
  fi
}
trap restore_addons EXIT
if [[ -d "$ROOT/addons" ]]; then
  rm -rf "$ROOT/.ci-addons"
  mv "$ROOT/addons" "$ROOT/.ci-addons"
fi
rm -f "$ROOT/.godot/extension_list.cfg"

echo "Importing project with $GODOT"
"$GODOT" --headless --path "$ROOT" --import --quit

note() {
  local dest="$1"
  cat >"$dest" <<EOF
子弹与飞碟 ${VERSION}

操作：A / D 或方向键左右移动，空格射击。
在飞机选择界面可选普通飞机、黄金飞机、蓝色飞机。

macOS：第一次打开若被系统拦截，请在「隐私与安全性」里选择仍要打开，
或对 .app 右键后选择「打开」。本包未使用 Apple 开发者证书签名。
EOF
}

pack_dir() {
  local src="$1"
  local archive_kind="$2"
  local archive="$3"
  rm -rf "$ROOT/build/stage"
  mkdir -p "$ROOT/build/stage/$PKG_NAME"
  cp -a "$src"/. "$ROOT/build/stage/$PKG_NAME/"
  printf '%s\n' "$VERSION" >"$ROOT/build/stage/$PKG_NAME/VERSION.txt"
  note "$ROOT/build/stage/$PKG_NAME/怎么玩.txt"
  rm -f "$archive"
  if [[ "$archive_kind" == "zip" ]]; then
    (
      cd "$ROOT/build/stage"
      zip -r "$archive" "$PKG_NAME"
    )
  else
    tar -C "$ROOT/build/stage" -czf "$archive" "$PKG_NAME"
  fi
  if [[ "$archive_kind" == "zip" ]]; then
    unzip -l "$archive" | grep -F "$PKG_NAME/VERSION.txt" >/dev/null
  else
    tar -tzf "$archive" | grep -F "$PKG_NAME/VERSION.txt" >/dev/null
  fi
}

echo "Exporting Windows"
"$GODOT" --headless --path "$ROOT" --export-release "Windows Desktop" "$ROOT/build/windows/bullets-and-ufo.exe"
pack_dir "$ROOT/build/windows" zip "$WIN_ZIP"

echo "Exporting Linux"
"$GODOT" --headless --path "$ROOT" --export-release "Linux" "$ROOT/build/linux/bullets-and-ufo.x86_64"
chmod +x "$ROOT/build/linux/bullets-and-ufo.x86_64"
pack_dir "$ROOT/build/linux" tar "$LIN_TAR"

echo "Exporting macOS"
"$GODOT" --headless --path "$ROOT" --export-release "macOS" "$ROOT/build/macos/bullets-and-ufo.zip"
rm -rf "$ROOT/build/macos/unpacked"
mkdir -p "$ROOT/build/macos/unpacked"
unzip -q "$ROOT/build/macos/bullets-and-ufo.zip" -d "$ROOT/build/macos/unpacked"
pack_dir "$ROOT/build/macos/unpacked" zip "$MAC_ZIP"

echo "Artifacts:"
ls -lh "$DIST"

test -s "$WIN_ZIP"
test -s "$LIN_TAR"
test -s "$MAC_ZIP"
file "$ROOT/build/windows/bullets-and-ufo.exe" | grep -q "PE32+"
file "$ROOT/build/linux/bullets-and-ufo.x86_64" | grep -q "ELF"
unzip -l "$MAC_ZIP" | grep -F "Contents/MacOS" >/dev/null
