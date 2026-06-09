# Deployment guide

## Prerequisites

- Flutter SDK (Dart 3) — `flutter doctor` should pass for your target platforms.
- A Firebase project (only if you want a real backend).

## 1. Install dependencies

```sh
flutter pub get
```

## 2. (Optional) Configure Firebase

```sh
dart pub global activate flutterfire_cli
flutterfire configure          # generates lib/firebase_options.dart + platform files
firebase deploy --only firestore:rules   # deploy firestore.rules
```

Then build/run with the backend enabled by passing the dart-define:

```sh
--dart-define=USE_FIREBASE=true
```

Without this flag the app uses the seeded in-memory backend.

## 3. Build per platform

### Web
```sh
flutter build web --release --dart-define=USE_FIREBASE=true
# Output: build/web  → host on Firebase Hosting, Netlify, etc.
firebase deploy --only hosting
```

### Android
```sh
flutter build apk --release            # APK
flutter build appbundle --release      # Play Store AAB
```

### iOS
```sh
flutter build ipa --release            # then upload via Xcode/Transporter
```

### Windows / macOS / Linux (desktop)
```sh
flutter build windows --release
flutter build macos --release
flutter build linux --release
```

## 4. CI

GitHub Actions runs `flutter analyze` and `flutter test` on every push and pull
request — see [`.github/workflows/ci.yml`](../.github/workflows/ci.yml).

## Environment flags

| Flag | Default | Purpose |
| --- | --- | --- |
| `USE_FIREBASE` | `false` | Use Firestore/Firebase Auth instead of in-memory data |

Pass flags with `--dart-define=NAME=value` to `flutter run`/`flutter build`.
