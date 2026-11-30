#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" ]]; then
    printf 'Usage: %s path/to/app-release.apk\n' "$0" >&2
    exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
apk_source="$(realpath "$1")"
apk_destination="$repo_root/game/app-release.apk"

if [[ "$apk_source" != "$apk_destination" ]]; then
    cp -- "$apk_source" "$apk_destination"
fi

timestamp="$(date -u +'%Y-%m-%dT%H:%M:%S.%3NZ')"
printf '{"lastModified":"%s"}\n' "$timestamp" > "$apk_destination.json"
printf 'Updated APK and timestamp: %s\n' "$apk_destination"
