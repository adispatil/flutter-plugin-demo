# Distribution Package

This is a distribution package of the pmfdemo Flutter plugin.

## Important Notes

- **Android source code is hidden**: The Android implementation is compiled and obfuscated in the AAR file
- **iOS source code is hidden**: The iOS implementation is compiled into a framework
- **All functionality preserved**: Flutter MethodChannel calls work normally with compiled code
- **No source code exposure**: Both Android Kotlin and iOS Swift source code are not included in this distribution

## Structure

```
pmfdemo-dist/
├── lib/                          # Dart code (public API)
├── android/
│   ├── build.gradle              # Uses AAR, not source
│   ├── proguard-rules.pro
│   └── libs/
│       ├── pmfdemo-release.aar  # Compiled, obfuscated plugin code
│       └── toastylibrary-release.aar
└── ios/                          # iOS implementation
    ├── pmfdemo.podspec          # Uses framework, not source
    └── Frameworks/
        └── PmfdemoPlugin.framework  # ✅ iOS code (hidden, compiled)
```

## Usage

Add to your `pubspec.yaml`:

```yaml
dependencies:
  pmfdemo:
    path: ./path/to/pmfdemo-dist
```

Then use normally in your Flutter code:

```dart
import 'package:pmfdemo/pmfdemo.dart';

final pmfdemo = Pmfdemo();
await pmfdemo.showToast(message: "Hello");
```

All methods work via MethodChannel - no source code needed!
