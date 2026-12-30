#!/usr/bin/env bash
# MediTike — build de l'application native Android (interface embarquée) : APK release signé.
# Prérequis (déjà en place dans ce dépôt de travail) : JDK 21 (.jdk/), SDK Android (.android-sdk/),
# keystore download/meditike-release.keystore + download/meditike-keystore.env.
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)
export ANDROID_HOME="$ROOT/.android-sdk" ANDROID_SDK_ROOT="$ROOT/.android-sdk"
export JAVA_HOME="${JAVA_HOME:-$ROOT/.jdk}" GRADLE_USER_HOME="$ROOT/.gradle-home"
export PATH="$JAVA_HOME/bin:$PATH"

echo "▸ 1. Interface embarquée → out/"
rm -rf out && mkdir -p out/fonts
cp mobile-app/index.html mobile-app/app.css mobile-app/app.js mobile-app/logo.svg out/
cp mobile-app/fonts/*.ttf out/fonts/
echo "  $(ls out | wc -l) fichiers, $(du -sh out | cut -f1)"

echo "▸ 2. Capacitor sync (android)"
npx cap sync android 2>&1 | grep -E "✔|✖|error|Error" || true

echo "▸ 3. Gradle assembleRelease (signé)"
set -a; . "$ROOT/download/meditike-keystore.env"; set +a
export ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_STORE_FILE="$MEDITIKE_UPLOAD_STORE_FILE" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_STORE_PASSWORD="$MEDITIKE_UPLOAD_STORE_PASSWORD" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_KEY_ALIAS="$MEDITIKE_UPLOAD_KEY_ALIAS" \
       ORG_GRADLE_PROJECT_MEDITIKE_UPLOAD_KEY_PASSWORD="$MEDITIKE_UPLOAD_KEY_PASSWORD"
( cd android && ./gradlew assembleRelease --no-daemon -q -Dorg.gradle.jvmargs=-Xmx1200m )
APK=android/app/build/outputs/apk/release/app-release.apk
test -f "$APK"
"$ANDROID_HOME/build-tools/35.0.0/apksigner" verify --print-certs "$APK" | grep -E "Signer #1 certificate DN" || true

echo "▸ 4. Livraison"
V=$(grep -o 'versionName "[0-9.]*"' android/app/build.gradle | grep -o '[0-9.]*')
VC=$(grep -o 'versionCode [0-9]*' android/app/build.gradle | grep -o '[0-9]*')
cp "$APK" "download/MediTike-v${V}-native.apk"
cp "$APK" public/MediTike.apk
python3 - "$V" "$VC" <<'EOF'
import json, sys, datetime
v, vc = sys.argv[1], int(sys.argv[2])
json.dump({"version": f"v{v}", "versionCode": vc, "apkUrl": "/MediTike.apk",
          "releaseNotes": "Application native MediTike : interface embarquée aux couleurs du site, recherche, pharmacies de garde, demandes et réponses, notifications",
          "releaseDate": datetime.date.today().isoformat()}, open("public/version.json", "w"), ensure_ascii=False, indent=2)
open("public/version.json", "a").write("\n")
EOF
ls -la "download/MediTike-v${V}-native.apk" public/MediTike.apk
echo "✓ APK v$V (versionCode $VC) prêt"
