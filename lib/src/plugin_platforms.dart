import 'dart:ffi' as ffi;
import 'package:flutter_lame/flutter_lame.dart';

class FlutterLamePluginDarwin {
  static void registerWith() {
    lameLoader = _DarwinLameLoader();
  }
}

class _DarwinLameLoader extends LameLibraryLoader {
  @override
  ffi.DynamicLibrary load() {
    // On iOS and macOS the LAME sources are linked into the application, so the
    // symbols are already in the running process. Looking them up there works
    // under both CocoaPods and Swift Package Manager, whereas opening
    // `flutter_lame.framework/flutter_lame` by path only works for the pod.
    return ffi.DynamicLibrary.process();
  }
}
