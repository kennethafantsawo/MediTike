import type { CapacitorConfig } from "@capacitor/cli";

/**
 * Configuration Capacitor pour MediTike — application native (interface embarquée).
 *
 * - webDir "out" : l'interface mobile spécifique (mobile-app/) est EMBARQUÉE dans l'APK :
 *   la coque fonctionne hors ligne, seules les données viennent de l'API du site.
 * - CapacitorHttp : les requêtes passent par la couche native (pas de contrainte CORS,
 *   cookies de session HTTP-only gérés nativement).
 * - Modules natifs : notifications locales, splash, barre d'état aux couleurs de marque.
 *
 * L'API distante est définie dans mobile-app/app.js (constante API).
 */
const config: CapacitorConfig = {
  appId: "tg.meditike.app",
  appName: "MediTike",
  webDir: "out",
  backgroundColor: "#06180f",
  server: {
    androidScheme: "https",
    cleartext: false,
  },
  android: {
    allowMixedContent: false,
    captureInput: true,
    webContentsDebuggingEnabled: false,
  },
  ios: {
    contentInset: "always",
    scrollEnabled: true,
  },
  plugins: {
    CapacitorHttp: {
      enabled: true,
    },
    SplashScreen: {
      launchShowDuration: 1800,
      backgroundColor: "#06180f",
      androidSplashResourceName: "splash",
      androidScaleType: "CENTER_CROP",
      showSpinner: false,
      iosSpinnerStyle: "small",
      splashFullScreen: true,
      splashImmersive: true,
    },
  },
};

export default config;
