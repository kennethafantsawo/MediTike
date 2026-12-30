import type { CapacitorConfig } from "@capacitor/cli";

/**
 * Configuration Capacitor pour MediTike — mode hybride éprouvé :
 * l'application charge DIRECTEMENT le site MediTike (https://medi-tike.vercel.app)
 * dans la WebView. C'est le design historique de l'app : l'interface connue des
 * utilisateurs, les mises à jour du site sans republier d'APK.
 *
 * - server.url : le site est l'app (origine https://medi-tike.vercel.app → aucune
 *   contrainte CORS, sessions cookies natives au WebView, tout fonctionne).
 * - allowNavigation : navigation restreinte au domaine MediTike (les liens externes
 *   s'ouvrent dans le navigateur système).
 * - Marque : splash + icônes générées, barre d'état vert profond (styles.xml).
 *
 * (Une interface embarquée alternative existe dans mobile-app/ mais n'est PAS
 * utilisée par cet APK : mode abandonné — requêtes cross-origin sans cookies natifs.)
 */
const config: CapacitorConfig = {
  appId: "tg.meditike.app",
  appName: "MediTike",
  webDir: "out",
  backgroundColor: "#0f5132",
  server: {
    // URL de production Vercel — l'APK charge l'app depuis ici
    url: "https://medi-tike.vercel.app",
    cleartext: false,
    androidScheme: "https",
    // Sécurité : navigation restreinte au domaine Vercel uniquement
    allowNavigation: ["medi-tike.vercel.app", "*.vercel.app"],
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
    SplashScreen: {
      launchShowDuration: 3000,
      backgroundColor: "#0f5132",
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
