#!/bin/sh
set -e
DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
GRADLE_VERSION=8.7
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/janthra-gradle"
DIST="$CACHE_DIR/gradle-$GRADLE_VERSION/bin/gradle"
if [ ! -x "$DIST" ]; then
  mkdir -p "$CACHE_DIR"
  TMP="$CACHE_DIR/gradle-$GRADLE_VERSION.zip"
  echo "Downloading Gradle $GRADLE_VERSION..."
  curl -fsSL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$TMP"
  rm -rf "$CACHE_DIR/gradle-$GRADLE_VERSION"
  unzip -q "$TMP" -d "$CACHE_DIR"
fi
exec "$DIST" "$@"
