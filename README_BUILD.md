# Janthra AI V2 Android — Build

Requirements: JDK 17+, internet access for the Gradle wrapper's first run.

## GitHub Codespaces

```bash
chmod +x gradlew BUILD_APK.sh
./BUILD_APK.sh
```

APK output:

`app/build/outputs/apk/debug/app-debug.apk`

For a LAN backend, the app permits HTTP during development. Use HTTPS and disable cleartext for production.
