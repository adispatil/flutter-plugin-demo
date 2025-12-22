# Quick Start - Building Distribution Package

## Quick Commands

### 1. Build Obfuscated AAR

```bash
cd android
./gradlew clean assembleRelease
cd ..
```

**Output**: `android/build/outputs/aar/pmfdemo-release.aar`

### 2. Build Distribution Package

```bash
./scripts/build_distribution.sh
```

**Output**: `dist/` directory with all files ready for distribution

### 3. Verify Distribution

```bash
ls -la dist/
# Should see:
# - lib/ (Dart code)
# - android/libs/pmfdemo-release.aar (compiled code)
# - android/build.gradle (uses AAR)
# NO android/src/ directory!
```

### 4. Deliver to Client

```bash
cd dist
zip -r ../pmfdemo-distribution.zip .
```

## What's Hidden?

✅ **Android source code** (`android/src/main/kotlin/`) - Compiled in AAR
✅ **Implementation details** - Obfuscated by ProGuard
✅ **Internal classes** - Not exposed

## What's Exposed?

✅ **Dart public API** - Only public methods
✅ **MethodChannel interface** - Required for Flutter
✅ **Compiled AAR** - Obfuscated bytecode

## Client Usage

Client adds to `pubspec.yaml`:
```yaml
dependencies:
  pmfdemo:
    path: ./path/to/dist
```

Then uses normally:
```dart
final pmfdemo = Pmfdemo();
await pmfdemo.showToast(message: "Hello");
```

All methods work via MethodChannel - no source code needed!

