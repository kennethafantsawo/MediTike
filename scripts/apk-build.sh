#!/usr/bin/env bash
# MediTike — build APK (design hybride : l'app charge le site https://medi-tike.vercel.app).
# Prérequis : scripts/setup-android.sh (JDK 21, SDK, clé de signature) déjà exécuté.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)
export ANDROID_HOME="$ROOT/.android-sdk" ANDROID_SDK_ROOT="$ROOT/.android-sdk"
export JAVA_HOME="$ROOT/.jdk" GRADLE_USER_HOME="$ROOT/.gradle-home"
export PATH="$JAVA_HOME/bin:$PATH"
[ -d out ] || { echo "out/ manquant (webDir Capacitor)"; exit 1; }
npx cap sync android 2>&1 | grep -E "✔|✖" || true
set -a; . "$ROOT/download/meditike-keystore.env"; set +a
export ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_STORE_FILE="$MEDITIKE_UPLOAD_STORE_FILE" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_STORE_PASSWORD="$MEDITIKE_UPLOAD_STORE_PASSWORD" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_KEY_ALIAS="$MEDITIKE_UPLOAD_KEY_ALIAS" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_KEY_PASSWORD="$MEDITIKE_UPLOAD_KEY_PASSWORD"
( cd android && ./gradlew assembleRelease --no-daemon -q -Dorg.gradle.jvmargs=-Xmx1200m )
APK=android/app/build/outputs/apk/release/app-release.apk
"$ANDROID_HOME/build-tools/35.0.0/apksigner" verify "$APK" >/dev/null
V=$(grep -o 'versionName "[0-9.]*"' android/app/build.gradle | grep -o '[0-9.]*')
VC=$(grep -o 'versionCode [0-9]*' android/app/build.gradle | grep -o '[0-9]*')
cp "$APK" "download/MediTike-v${V}.apk" && cp "$APK" public/MediTike.apk
python3 - "$V" "$VC" <<'PY'
import json, sys, datetime
v, vc = sys.argv[1], int(sys.argv[2])
json.dump({"version": f"v{v}", "versionCode": vc, "apkUrl": "/MediTike.apk",
  "releaseNotes": "Application MediTike — le site MediTike dans votre poche, mises à jour automatiques.",
  "releaseDate": datetime.date.today().isoformat()}, open("public/version.json", "w"), ensure_ascii=False, indent=2)
open("public/version.json", "a").write("\n")
PY
echo "✓ APK v$V (versionCode $VC) — design hybride (site chargé directement)"
