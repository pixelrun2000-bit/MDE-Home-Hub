#!/usr/bin/env bash
set -euo pipefail

RES_DIR="android/app/src/main/res/drawable"
MANIFEST="android/app/src/main/AndroidManifest.xml"
mkdir -p "$RES_DIR"

cat > "$RES_DIR/mde_home_launcher.xml" <<'XML'
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#172B45"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M14,51 L54,18 L94,51 L87,59 L82,55 L82,88 L26,88 L26,55 L21,59 Z" />
    <path
        android:fillColor="#35C6D8"
        android:pathData="M45,64h18v24h-18z" />
    <path
        android:fillColor="#172B45"
        android:pathData="M34,58h12v12h-12z M62,58h12v12h-12z" />
    <path
        android:fillColor="#35C6D8"
        android:pathData="M49,10a5,5 0,1 0,10 0a5,5 0,1 0,-10 0" />
</vector>
XML

python3 - <<'PY'
from pathlib import Path
manifest = Path("android/app/src/main/AndroidManifest.xml")
content = manifest.read_text()
content = content.replace('android:icon="@mipmap/ic_launcher"', 'android:icon="@drawable/mde_home_launcher"')
manifest.write_text(content)
if '@drawable/mde_home_launcher' not in content:
    raise SystemExit("Could not set MDE Home launcher icon in AndroidManifest.xml")
PY
