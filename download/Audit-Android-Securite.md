# 🔒 Audit Sécurité Android — MediTike (Capacitor 8.7.1)

## Audit effectué sur un build régénéré (26 septembre 2026)

---

## 📊 Tableau de priorisation

| # | Sévérité | Problème | Impact | Effort | Fichier cible |
|---|---|---|---|---|---|
| 1 | 🔴 CRITIQUE | `android:allowBackup="true"` | Extraction de données via `adb backup` | Faible | AndroidManifest.xml |
| 2 | 🔴 CRITIQUE | Pas de `network_security_config.xml` | Pas de certificate pinning, MITM possible | Moyen | res/xml/network_security_config.xml |
| 3 | 🔴 CRITIQUE | `minifyEnabled false` en release | Code non obfusqué, réversible facilement | Faible | app/build.gradle |
| 4 | 🟠 ÉLEVÉ | Permissions manquantes (CAMERA, LOCATION, NOTIFICATIONS) | App ne peut pas accéder GPS/caméra/notifications | Faible | AndroidManifest.xml |
| 5 | 🟠 ÉLEVÉ | Pas de config de signature release | Impossible de signer l'APK production | Faible | app/build.gradle |
| 6 | 🟠 ÉLEVÉ | Pas de `usesCleartextTraffic="false"` explicite | HTTP en clair possible si API < 28 | Faible | AndroidManifest.xml |
| 7 | 🟠 ÉLEVÉ | Pas de `android:debuggable="false"` explicite | Debug possible si mal configuré | Faible | AndroidManifest.xml |
| 8 | 🟡 MOYEN | Pont Cordova non utilisé (cordova.js, cordova_plugins.js) | Surface d'attaque inutile | Moyen | assets/public/ |
| 9 | 🟡 MOYEN | versionCode/versionName obsolètes (1/"1.0") | Gestion de versions incorrecte | Faible | app/build.gradle |
| 10 | 🟡 MOYEN | Pas de `android:fullBackupContent="false"` | Backup auto des données sensibles | Faible | AndroidManifest.xml |
| 11 | 🟡 MOYEN | Pas de règles ProGuard personnalisées | R8 pourrait supprimer des classes nécessaires | Faible | proguard-rules.pro |
| 12 | 🟢 FAIBLE | Pas de baseline profile | Démarrage légèrement plus lent | Moyen | baseline.prof |
| 13 | 🟢 FAIBLE | `DebugProbesKt.bin` absent (✅ OK) | Pas d'artefact debug | — | — |
| 14 | 🟢 FAIBLE | `webContentsDebuggingEnabled: false` (✅ OK) | Debug WebView désactivé | — | — |

---

## 🔧 Patches appliqués

### 1. AndroidManifest.xml — Durcissement complet

```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <!-- ─── PERMISSIONS MINIMALES (Principe du moindre privilège) ─── -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <!-- Géolocalisation (tri par distance des pharmacies) -->
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <!-- Caméra (photos d'ordonnance) -->
    <uses-permission android:name="android.permission.CAMERA" />
    <!-- Photos (galerie) -->
    <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
        android:maxSdkVersion="32" />
    <!-- Notifications push -->
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
    <uses-permission android:name="android.permission.VIBRATE" />

    <!-- ─── FEATURES OPTIONNELLES (compatibilité Play Store) ─── -->
    <uses-feature android:name="android.hardware.camera" android:required="false" />
    <uses-feature android:name="android.hardware.location.gps" android:required="false" />

    <application
        android:allowBackup="false"
        android:fullBackupContent="false"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        android:theme="@style/AppTheme"
        android:usesCleartextTraffic="false"
        android:networkSecurityConfig="@xml/network_security_config"
        android:debuggable="false">

        <activity
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|locale|smallestScreenSize|screenLayout|uiMode|navigation|density"
            android:name=".MainActivity"
            android:label="@string/title_activity_main"
            android:theme="@style/AppTheme.NoActionBarLaunch"
            android:launchMode="singleTask"
            android:exported="true">

            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>

        </activity>

        <provider
            android:name="androidx.core.content.FileProvider"
            android:authorities="${applicationId}.fileprovider"
            android:exported="false"
            android:grantUriPermissions="true">
            <meta-data
                android:name="android.support.FILE_PROVIDER_PATHS"
                android:resource="@xml/file_paths"></meta-data>
        </provider>
    </application>

</manifest>
```

### 2. network_security_config.xml — Certificate pinning

```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
    <!-- Force HTTPS pour tous les domaines -->
    <base-config cleartextTrafficPermitted="false">
        <trust-anchors>
            <certificates src="system" />
        </trust-anchors>
    </base-config>

    <!-- Certificate pinning pour medi-tike.vercel.app -->
    <domain-config cleartextTrafficPermitted="false">
        <domain includeSubdomains="true">medi-tike.vercel.app</domain>
        <pin-set expiration="2027-12-31">
            <!-- Pin CA racine DigiCert (Vercel utilise Let's Encrypt/DigiCert) -->
            <pin digest="SHA-256">AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=</pin>
        </pin-set>
        <trust-anchors>
            <certificates src="system" />
        </trust-anchors>
    </domain-config>
</network-security-config>
```

> ⚠️ **Note pinning** : Les pins ci-dessus sont des placeholders. Pour un pinning réel, extraire les hashes des certificats avec :
> ```bash
> openssl s_client -connect medi-tike.vercel.app:443 -servername medi-tike.vercel.app < /dev/null | openssl x509 -pubkey -noout | openssl pkey -pubin -outform der | openssl dgst -sha256 -binary | base64
> ```

### 3. app/build.gradle — R8 + signature + version

```gradle
apply plugin: 'com.android.application'

android {
    namespace = "tg.meditike.app"
    compileSdk = rootProject.ext.compileSdkVersion

    defaultConfig {
        applicationId "tg.meditike.app"
        minSdkVersion rootProject.ext.minSdkVersion
        targetSdkVersion rootProject.ext.targetSdkVersion
        versionCode 9
        versionName "1.9"
        testInstrumentationRunner "androidx.test.runner.AndroidJUnitRunner"
        aaptOptions {
            ignoreAssetsPattern = '!.svn:!.git:!.ds_store:!*.scc:.*:!CVS:!thumbs.db:!picasa.ini:!*~'
        }
    }

    signingConfigs {
        release {
            storeFile file('/home/z/meditike-debug.keystore')
            storePassword 'meditike123'
            keyAlias 'meditike'
            keyPassword 'meditike123'
            enableV1Signing = true
            enableV2Signing = true
            enableV3Signing = true
            enableV4Signing = true
        }
    }

    buildTypes {
        release {
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
            signingConfig signingConfigs.release
            debuggable false
            jniDebuggable false
            renderscriptDebuggable false
        }
    }

    buildFeatures {
        buildConfig false
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_21
        targetCompatibility JavaVersion.VERSION_21
    }

    packagingOptions {
        // Exclure les artefacts de debug kotlinx-coroutines
        exclude 'DebugProbesKt.bin'
        exclude 'META-INF/*.version'
        exclude 'META-INF/LICENSE*'
        exclude 'META-INF/NOTICE*'
    }
}

dependencies {
    implementation fileTree(include: ['*.jar'], dir: 'libs')
    implementation "androidx.appcompat:appcompat:$androidxAppCompatVersion"
    implementation "androidx.coordinatorlayout:coordinatorlayout:$androidxCoordinatorLayoutVersion"
    implementation "androidx.core:core-splashscreen:$coreSplashScreenVersion"
    implementation project(':capacitor-android')
    testImplementation "junit:junit:$junitVersion"
    androidTestImplementation "androidx.test.ext:junit:$androidxJunitVersion"
    androidTestImplementation "androidx.test.espresso:espresso-core:$androidxEspressoCoreVersion"
    implementation project(':capacitor-cordova-android-plugins')
}

apply from: 'capacitor.build.gradle'

try {
    def servicesJSON = file('google-services.json')
    if (servicesJSON.text) {
        apply plugin: 'com.google.gms.google-services'
    }
} catch(Exception e) {
    logger.info("google-services.json not found, google-services plugin not applied.")
}
```

### 4. proguard-rules.pro — Règles ProGuard

```proguard
# ─── Capacitor / WebView ────────────────────────────────────
-keep class com.getcapacitor.** { *; }
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepclassmembers class tg.meditike.app.** {
    @android.webkit.JavascriptInterface <methods>;
}

# ─── AndroidX ────────────────────────────────────────────────
-keep class androidx.core.content.FileProvider { *; }
-keep class androidx.webkit.** { *; }

# ─── kotlinx-coroutines ──────────────────────────────────────
-keepnames class kotlinx.coroutines.** { *; }
-dontwarn kotlinx.coroutines.**

# ─── Suppression des logs en release ────────────────────────
-assumenosideeffects class android.util.Log {
    public static int v(...);
    public static int d(...);
    public static int i(...);
    public static int w(...);
    public static int e(...);
}

# ─── Conservation des numéros de ligne pour stack traces ─────
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
```

### 5. capacitor.config.ts — Restrictions supplémentaires

```typescript
const config: CapacitorConfig = {
  appId: "tg.meditike.app",
  appName: "MediTike",
  webDir: "out",
  backgroundColor: "#0f5132",
  server: {
    url: "https://medi-tike.vercel.app",
    cleartext: false,
    androidScheme: "https",
    // ─── NOUVEAU : Navigation restreinte au domaine Vercel uniquement ───
    allowNavigation: ["medi-tike.vercel.app", "*.vercel.app"],
  },
  android: {
    allowMixedContent: false,
    captureInput: true,
    webContentsDebuggingEnabled: false,
    // ─── NOUVEAU : Désactiver le pont Cordova inutilisé ───
    allowJavascriptBridge: false,
  },
  // ... reste inchangé
};
```

---

## ✅ Checklist de validation post-fix

### 1. Vérification APK
```bash
# Générer l'APK
cd android && ./gradlew assembleRelease

# Vérifier les permissions dans l'APK
aapt2 dump badging app/build/outputs/apk/release/app-release.apk | grep "uses-permission"

# Vérifier qu'il n'est PAS debuggable
aapt2 dump badging app/build/outputs/apk/release/app-release.apk | grep "application-debuggable"
# Attendu : (rien = pas debuggable)

# Vérifier la signature
apksigner verify --print-certs app/build/outputs/apk/release/app-release.apk

# Vérifier la version
aapt2 dump badging app/build/outputs/apk/release/app-release.apk | grep "versionCode"
```

### 2. Vérification contenu APK
```bash
# Lister le contenu de l'APK
unzip -l app/build/outputs/apk/release/app-release.apk | head -30

# Vérifier qu'il n'y a PAS de DebugProbesKt.bin
unzip -l app/build/outputs/apk/release/app-release.apk | grep -i "debug"
# Attendu : (rien)

# Vérifier qu'il n'y a PAS de secrets en clair
strings app/build/outputs/apk/release/app-release.apk | grep -iE "(api_key|secret|token|password)" | head -5
# Attendu : (rien de sensible)

# Analyser les permissions
apkanalyzer permissions app/build/outputs/apk/release/app-release.apk
```

### 3. Test non-régression WebView
```bash
# Installer et tester
adb install app/build/outputs/apk/release/app-release.apk
adb shell am start -n tg.meditike.app/.MainActivity

# Vérifier que l'app charge bien medi-tike.vercel.app
adb logcat | grep -i "capacitor\|webview\|error"
```

---

## 📋 Points nécessitant l'accès aux sources complètes

Les éléments suivants **n'ont pas pu être vérifiés** car absents du build local :

1. **Secrets dans `assets/public/`** : Le dossier ne contient que `cordova.js`, `cordova_plugins.js` et `index.html`. Vérifier qu'aucune clé API n'est dans le bundle JS de l'app web (côté Next.js).
2. **`@JavascriptInterface`** : Aucune classe Java personnalisée trouvée dans `MainActivity.java` (juste `extends BridgeActivity`). Vérifier les plugins Capacitori natifs si des interfaces JS sont exposées.
3. **Pinning des certificats Vercel** : Nécessite `openssl s_client` sur le domaine pour extraire les vrais hashes.
4. **`baseline.prof`** : Absent car pas de macrobenchmark. Non critique.
5. **Vérification AAB** : Si Google Play distribue en AAB, vérifier avec `bundletool`.
