#!/usr/bin/env sh
set -eu

if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle 8.7 is required. Install it or use Android Studio / the included GitHub Actions workflow." >&2
  exit 1
fi

gradle --no-daemon :app:assembleDebug
echo
echo "APK: app/build/outputs/apk/debug/app-debug.apk"
