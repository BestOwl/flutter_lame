## 1.1.0

* Swift Package Manager support for iOS and macOS. The Apple loader now resolves LAME symbols with `DynamicLibrary.process()`, which works under both CocoaPods and Swift Package Manager.
* Android: build `libmp3lame.so` 16 KB page aligned for Android 15+ devices.
* Vendor the LAME sources instead of using a git submodule, since pub does not fetch submodules for git dependencies.

## 1.0.0

- Initial release.
- Provide `LameMp3Encoder` class
- Bundle with `libmp3lame` library

## 1.0.1
- Update `dart_lame` to 1.0.3 to fix unable to encode PCM-16 data

## 1.0.2
- Fix Windows build issue.

## 1.0.3
- Fix #5: add Android plugin namespace if required
- Changed Android package id to `io.github.bestowl.flutter_lame`
- example: apply Android plugin declaratively
- example: update dependencies
- Update SDK constraint to `>=2.18.0 <4.0.0` 