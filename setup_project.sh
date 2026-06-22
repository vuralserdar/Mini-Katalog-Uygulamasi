#!/usr/bin/env bash
set -euo pipefail

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter bulunamadı. Önce Flutter SDK kurulumunu tamamlayın."
  exit 1
fi

BACKUP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$BACKUP_DIR"; }
trap cleanup EXIT

cp -R lib assets test screenshots "$BACKUP_DIR/"
cp pubspec.yaml analysis_options.yaml README.md .gitignore "$BACKUP_DIR/"

flutter create --platforms=android --project-name mini_katalog_app .

rm -rf lib assets test screenshots
cp -R "$BACKUP_DIR/lib" "$BACKUP_DIR/assets" "$BACKUP_DIR/test" "$BACKUP_DIR/screenshots" .
cp "$BACKUP_DIR/pubspec.yaml" "$BACKUP_DIR/analysis_options.yaml" "$BACKUP_DIR/README.md" "$BACKUP_DIR/.gitignore" .

MANIFEST="android/app/src/main/AndroidManifest.xml"
if ! grep -q 'android.permission.INTERNET' "$MANIFEST"; then
  python3 - <<'PY'
from pathlib import Path
p = Path('android/app/src/main/AndroidManifest.xml')
s = p.read_text()
needle = '<manifest xmlns:android="http://schemas.android.com/apk/res/android">'
replacement = needle + '\n    <uses-permission android:name="android.permission.INTERNET" />'
if needle in s:
    s = s.replace(needle, replacement, 1)
p.write_text(s)
PY
fi

flutter pub get
flutter analyze
printf '\nHazır. Çalıştırmak için: flutter run\n'
