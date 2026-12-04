// Public download settings for the APK hosted in GitHub Releases.
window.SOUNDSIGHT_CONFIG = Object.freeze({
  // Public Firebase web-app configuration; Firestore rules protect private data.
  firebase: Object.freeze({
    apiKey: "AIzaSyD8LHyJ6Vxyd4lreg_aZ1Cshixoc7dtgQQ",
    appId: "1:8298251409:web:856229315644c7c1902b30",
    projectId: "soundsight-b1d16",
    authDomain: "soundsight-b1d16.firebaseapp.com",
  }),
  downloadUrl: "https://github.com/Fernandez-CJj/SoundSight/releases/download/v1.0.2/SoundSight.apk",
  version: "1.0.2",
  minimumAndroid: "7.0",
  fileSizeBytes: 377844180,
  sha256: "c5766e8b90c000c3e2fdbf2e4b8a64dda8317c5a7a3158ba3d00ffad6f9e701b",
  supportUrl: "https://github.com/Fernandez-CJj/SoundSight/issues",
  // Add a real support address when available; the email card stays hidden otherwise.
  supportEmail: "",
  // Optional HTTPS collector for anonymous download_requested events, grouped by UTC day.
  // A request is not a completed download. Installations need a separate app-side event.
  downloadTrackingEndpoint: "",
});
