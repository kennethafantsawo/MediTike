#!/usr/bin/env bash
# MediT — chaîne de build Android auto-contenue dans le dépôt de travail (dossiers ignorés par git).
# Installe : JDK 21 (Temurin) dans .jdk/, SDK Android (cmdline-tools, platform-tools, android-35,
# build-tools 35) dans .android-sdk/, puis GRADLE_USER_HOME=.gradle-home/ pour les caches.
# Si download/meditike-release.keystore est absent, génère une clé de signature (à conserver !).
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)
JDK="$ROOT/.jdk"; SDK="$ROOT/.android-sdk"
if [ ! -x "$JDK/bin/javac" ]; then
  echo "▸ JDK 21"
  mkdir -p "$JDK"
  curl -sL --max-time 600 -o /tmp/jdk21.tar.gz \
    "https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2/OpenJDK21U-jdk_x64_linux_hotspot_21.0.13.1_2.tar.gz"
  tar -xzf /tmp/jdk21.tar.gz -C "$JDK" --strip-components=1 && rm -f /tmp/jdk21.tar.gz
fi
export JAVA_HOME="$JDK" PATH="$JDK/bin:$PATH" ANDROID_HOME="$SDK" ANDROID_SDK_ROOT="$SDK"
"$JDK/bin/javac" -version
if [ ! -x "$SDK/cmdline-tools/latest/bin/sdkmanager" ]; then
  echo "▸ SDK Android"
  mkdir -p "$SDK/cmdline-tools" && cd "$SDK/cmdline-tools"
  curl -sL --max-time 600 -o cmdtools.zip "https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"
  unzip -q -o cmdtools.zip && mv cmdline-tools latest && rm -f cmdtools.zip
  (yes | ./latest/bin/sdkmanager --sdk_root="$SDK" --licenses >/dev/null 2>&1 || true)
  ./latest/bin/sdkmanager --sdk_root="$SDK" "platform-tools" "platforms;android-35" "build-tools;35.0.0" 2>&1 | grep -v "^\[=" | tail -2
  cd "$ROOT"
fi
echo "sdk.dir=$SDK" > android/local.properties
if [ ! -f download/meditike-release.keystore ]; then
  echo "▸ Clé de signature (nouvelle — à télécharger et conserver impérativement)"
  PASS=$(openssl rand -hex 12)
  "$JDK/bin/keytool" -genkeypair -v -keystore download/meditike-release.keystore -alias meditike -keyalg RSA -keysize 2048 \
    -validity 10000 -storepass "$PASS" -keypass "$PASS" -dname "CN=MediTike, OU=Mobile, O=MediTike, L=Lome, C=TG" 2>&1 | tail -1
  printf 'MEDITIKE_UPLOAD_STORE_FILE=%s\nMEDITIKE_UPLOAD_STORE_PASSWORD=%s\nMEDITIKE_UPLOAD_KEY_ALIAS=meditike\nMEDITIKE_UPLOAD_KEY_PASSWORD=%s\n' \
    "$ROOT/download/meditike-release.keystore" "$PASS" "$PASS" > download/meditike-keystore.env
fi
echo "✓ chaîne Android prête"
