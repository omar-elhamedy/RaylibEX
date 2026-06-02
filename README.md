# Flutter Test — Hello World

A minimal Flutter "Hello World" app for Android, used to validate the
Claude Code on the web workflow: write code → build an APK in CI → install on a device.

## Run locally

```bash
flutter pub get
flutter run        # on a connected device/emulator
flutter test       # run widget tests
flutter analyze    # static analysis
```

## Building the APK

Android APKs are built automatically by GitHub Actions (see
`.github/workflows/build-apk.yml`). The container used by Claude Code on the web
has a restricted network policy that blocks Google's Android download hosts
(`dl.google.com`, `maven.google.com`), so the APK is built on GitHub-hosted
runners instead and attached to a GitHub Release.

To trigger a build, push to the development branch or run the workflow manually
from the **Actions** tab. The resulting `app-release.apk` is uploaded as a build
artifact and attached to a `build-<run number>` release for download.

## Install on your Android device

1. Download `app-release.apk` from the workflow artifact or release.
2. On your phone, enable **Install unknown apps** for your browser/file manager.
3. Tap the APK to install and open it.
