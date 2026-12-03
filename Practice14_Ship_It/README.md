# Users API · Mobile Development Practice 13

Based on the supplied Users App archive. Its flat source files and feature folders coexisted; the final application uses one feature-first layout. The original user form, validation, profile fields, pull-to-refresh, HTTP timeout and server status handling are integrated. The standalone Git history starts at the uploaded snapshot; the ZIP supplied as input did not contain the laptop's .git directory.

## Android Studio

Open the extracted practice13_users_api folder containing pubspec.yaml. Run flutter pub get, select an Android emulator or phone, then run flutter run. To demonstrate the list and form offline after installing dependencies, use flutter run --dart-define=DEMO=true. Tap +, enter a name, username and email, save, and open the new row. JSONPlaceholder simulates POST requests; live creations are visible locally until the list reloads.

## Defence

Use git log --oneline --reverse for the moves. Inspect NOTES.md for the actual planted error. The widget tests cover offline Retry and the full form-to-detail flow. The analysis and Flutter tests below ran on Flutter 3.24.5. Device execution and DevTools rebuild profiling require an Android target.

## Verification

```text
$ flutter analyze --no-pub
Analyzing samira13...                                           
No issues found! (ran in 1.2s)
$ dart format .
Formatted 42 files (0 changed) in 0.46 seconds.
$ flutter test --no-pub -r expanded
00:00 +0: loading test/widget_test.dart
00:00 +0: test/widget_test.dart: create a user, open details and read the original profile fields
00:00 +1: test/widget_test.dart: create a user, open details and read the original profile fields
00:00 +2: test/widget_test.dart: create a user, open details and read the original profile fields
00:00 +3: test/widget_test.dart: create a user, open details and read the original profile fields
00:00 +4: test/widget_test.dart: create a user, open details and read the original profile fields
00:00 +5: test/widget_test.dart: create a user, open details and read the original profile fields
00:01 +6: test/widget_test.dart: create a user, open details and read the original profile fields
00:01 +7: test/widget_test.dart: create a user, open details and read the original profile fields
00:01 +8: test/widget_test.dart: create a user, open details and read the original profile fields
00:01 +9: test/widget_test.dart: create a user, open details and read the original profile fields
00:01 +10: test/features/users/users_screen_test.dart: shows the offline view and Retry
00:02 +11: All tests passed!
$ bash tool/check_layers.sh
```

## Practice 14 - Ship It

Application: Users
Application ID: kz.samira.users
Version: 1.0.1+2

### Run commands

flutter run

flutter run --dart-define=USE_FAKES=true

flutter run --dart-define-from-file=env/local.json

flutter build apk --release --dart-define-from-file=env/prod.json

### Release build

flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json

### Release checklist

- [x] Application ID - build.gradle
- [x] Version updated - pubspec.yaml
- [x] Private signing key created
- [x] Signing secrets ignored - .gitignore
- [x] Release signing configured
- [x] Environment configuration files
- [x] About screen implemented
- [ ] Developer host switch verified
- [x] Launcher icon generated
- [x] Splash screen generated
- [x] INTERNET permission - AndroidManifest.xml
- [x] Release APK and AAB built
- [ ] GitHub Release published
- [ ] Real-device testing and screenshots

### Build artifacts

- ARM64 APK: 16.7 MB
- ARMv7 APK: 14.1 MB
- x86_64 APK: 18.1 MB
- Android App Bundle: 49.0 MB
