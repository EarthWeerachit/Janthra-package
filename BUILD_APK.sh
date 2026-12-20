#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
chmod +x gradlew
if ! command -v java >/dev/null 2>&1; then
  echo "ERROR: Java/JDK 17 is required."
  exit 1
fi
JAVA_MAJOR=$(java -version 2>&1 | awk -F'[.\"]' '/version/ {print $2; exit}')
if [ "${JAVA_MAJOR:-0}" -lt 17 ]; then
  echo "ERROR: JDK 17+ required. Detected: ${JAVA_MAJOR:-unknown}"
  exit 1
fi
./gradlew clean assembleDebug --stacktrace
APK="app/build/outputs/apk/debug/app-debug.apk"
if [ ! -f "$APK" ]; then
  echo "ERROR: APK was not created at $APK"
  exit 2
fi
echo
echo "BUILD SUCCESSFUL"
echo "APK: $(pwd)/$APK"
