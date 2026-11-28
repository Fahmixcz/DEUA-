#!/usr/bin/env bash
# Jalankan: ./apply.sh /path/ke/DEUA-PROJECT
set -euo pipefail
REPO="${1:?Usage: ./apply.sh /path/ke/DEUA-PROJECT}"
SRC="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO"
git checkout main && git pull origin main
rm -rf gradle/wrapper gradlew gradlew.bat
cp -r "$SRC"/.github "$SRC"/app "$SRC"/settings.gradle.kts "$SRC"/build.gradle.kts \
      "$SRC"/gradle.properties "$SRC"/.gitignore .
git add -A
git commit -m "Fix Android build: Gradle 8.5, AGP 8.2.2, resources, workflow, DEUA.apk"
git push origin main
