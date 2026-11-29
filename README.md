# Flutter CI Demo

A Flutter counter app with a GitHub Actions CI pipeline. On every push and pull request to `main`, the pipeline installs the pinned Flutter version, runs `flutter analyze` and `flutter test`, and builds a debug APK.

## Flutter version

This project pins Flutter with [FVM](https://fvm.app). The version is recorded in `.fvmrc`, and CI reads the same file, so laptops and CI always use the same SDK.

## Setup

1. Install FVM once:

   ```
   dart pub global activate fvm
   ```

2. Clone the repo and open the project folder.

3. Install the pinned Flutter version:

   ```
   fvm install
   ```

4. Get dependencies and run the app:

   ```
   fvm flutter pub get
   fvm flutter run
   ```

5. In Android Studio, set the Flutter SDK path to `.fvm/flutter_sdk` inside the project.

**Windows note:** FVM creates a symbolic link, so either enable Developer Mode in Windows settings or run the terminal as administrator.

## Running checks locally

```
fvm flutter analyze
fvm flutter test
fvm flutter build apk --debug
```

## CI pipeline

The workflow lives in `.github/workflows/ci.yml` and runs these steps on an Ubuntu runner: checkout, set up Java 17, set up Flutter from `.fvmrc`, pub get, analyze, test, and build a debug APK.

## Upgrading Flutter

Run `fvm use <version>`, commit the updated `.fvmrc`, and open a pull request. CI and every developer move to the new version together.