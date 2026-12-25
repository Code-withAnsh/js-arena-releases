#!/bin/sh
# Installs the latest JS Arena release on macOS: downloads the .dmg and opens it so you can drag the app to Applications.
# Works only once a release has been published AND the repository (or a releases-only repository) is public.
# Override the repository with JSARENA_REPO=owner/name.
set -eu
REPO="${JSARENA_REPO:-Code-withAnsh/js-arena-releases}"
[ "$(uname -s)" = "Darwin" ] || { echo "This script is for macOS."; exit 1; }
case "$(uname -m)" in arm64) ARCH=arm64 ;; *) ARCH=x64 ;; esac
API="https://api.github.com/repos/$REPO/releases/latest"
JSON="$(curl -fsSL -H "Accept: application/vnd.github+json" "$API")" || { echo "No published release found for $REPO (or no access)."; exit 1; }
URL="$(printf '%s' "$JSON" | grep -o '"browser_download_url": *"[^"]*mac-'"$ARCH"'\.dmg"' | head -1 | sed 's/.*: *"//; s/"$//')"
[ -n "$URL" ] || { echo "The latest release has no macOS $ARCH installer."; exit 1; }
TMP="$(mktemp -d)"; curl -fL -o "$TMP/JS-Arena.dmg" "$URL"
echo "Downloaded. Opening the installer: drag JS Arena to Applications."
echo "The app is unsigned: the first time, right-click it in Applications and choose Open."
open "$TMP/JS-Arena.dmg"
