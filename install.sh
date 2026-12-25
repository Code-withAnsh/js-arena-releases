#!/bin/sh
set -eu
[ "$(uname -s)" = Darwin ] || { echo 'This installer is for macOS.'; exit 1; }
[ "$(uname -m)" = arm64 ] || { echo 'This installer needs an Apple Silicon Mac (M1 or newer).'; exit 1; }
tmp=$(mktemp -d "${TMPDIR:-/tmp}/codesaathi.XXXXXX")
trap 'hdiutil detach "$tmp/mount" >/dev/null 2>&1 || true; rm -rf "$tmp"' EXIT HUP INT TERM
mkdir -p "$tmp/mount" "${CODESAATHI_INSTALL_DIR:-$HOME/Applications}"
echo 'Downloading CodeSaathi (about 177 MB)...'
curl -fL --retry 2 -o "$tmp/CodeSaathi.dmg" 'https://github.com/Code-withAnsh/js-arena-releases/releases/download/v0.1.0/CodeSaathi-0.1.0-mac-arm64.dmg'
echo "2d2e5cf171f5e21128e3cbe4eb81c0605f55deb02541769c979f32a988306564  $tmp/CodeSaathi.dmg" | shasum -a 256 -c
hdiutil attach "$tmp/CodeSaathi.dmg" -nobrowse -readonly -mountpoint "$tmp/mount" >/dev/null
[ -d "$tmp/mount/CodeSaathi.app" ] || { echo 'The installer does not contain CodeSaathi.app.'; exit 1; }
ditto "$tmp/mount/CodeSaathi.app" "${CODESAATHI_INSTALL_DIR:-$HOME/Applications}/CodeSaathi.app"
echo "Installed CodeSaathi in ${CODESAATHI_INSTALL_DIR:-$HOME/Applications}."
if [ "${CODESAATHI_NO_OPEN:-0}" != 1 ]; then
  open "${CODESAATHI_INSTALL_DIR:-$HOME/Applications}/CodeSaathi.app"
fi
