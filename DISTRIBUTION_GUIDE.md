# Distribution Guide - Hiding Android Source Code

This guide explains how to build and distribute your Flutter plugin with hidden Android source code.

## Overview

When you distribute your Flutter plugin, the Android Kotlin source code gets exposed. This solution:
- ✅ Compiles Android code to an obfuscated AAR file
- ✅ Hides all Android source code from distribution
- ✅ Preserves all functionality via Flutter MethodChannel
- ✅ Works offline for client delivery

## How It Works

1. **Build Phase**: Your Android source code is compiled and obfuscated into an AAR file
2. **Distribution Phase**: The distribution package uses the AAR instead of source code
3. **Client Usage**: Flutter MethodChannel automatically connects to the plugin in the AAR

## Step-by-Step Instructions

### Step 1: Build the Obfuscated AAR

From the project root, run:

```bash
cd android
./gradlew clean assembleRelease
```

**Note**: If you don't have `gradlew` in the `android` directory, you can:
- Copy it from `example/android/gradlew` and `example/android/gradle/` directory
- Or use system Gradle: `gradle clean assembleRelease`

The AAR will be created at: `android/build/outputs/aar/pmfdemo-release.aar`

### Step 2: Build Distribution Package

Run the build script:

```bash
./scripts/build_distribution.sh
```

This script will:
1. Build the obfuscated AAR (if not already built)
2. Create a `dist/` directory
3. Copy only necessary files (Dart code, AAR, configuration)
4. **Exclude** Android source code (`android/src/`)

### Step 3: Verify Distribution

Check the `dist/` directory structure:

```
dist/
├── pubspec.yaml
├── lib/                          # Dart code (public API)
│   ├── pmfdemo.dart
│   ├── pmfdemo_platform_interface.dart
│   └── pmfdemo_method_channel.dart
├── android/
│   ├── build.gradle              # Uses AAR, not source
│   ├── proguard-rules.pro
│   └── libs/
│       ├── pmfdemo-release.aar  # ✅ Your code (hidden, obfuscated)
│       └── toastylibrary-release.aar
└── ios/                          # iOS files (if applicable)
```

**Important**: The `android/src/` directory is **NOT** included - source code is hidden!

### Step 4: Deliver to Client

1. Zip the `dist/` folder:
   ```bash
   cd dist
   zip -r ../pmfdemo-distribution.zip .
   ```

2. Send the zip file to your client

3. Client extracts and adds to their `pubspec.yaml`:
   ```yaml
   dependencies:
     pmfdemo:
       path: ./path/to/pmfdemo-dist
   ```

4. Client uses normally:
   ```dart
   import 'package:pmfdemo/pmfdemo.dart';
   
   final pmfdemo = Pmfdemo();
   await pmfdemo.showToast(message: "Hello");
   ```

## Technical Details

### Obfuscation Configuration

The `android/build.gradle` is configured with:
- `minifyEnabled true` - Enables code obfuscation
- `proguardFiles` - Uses ProGuard rules
- `consumerProguardFiles` - Provides rules to client apps

### ProGuard Rules

The `android/proguard-rules.pro` keeps:
- Plugin class and public methods (required for MethodChannel)
- Flutter plugin interfaces
- Method channel handler methods
- ActivityAware methods

All other code is obfuscated/removed.

### Distribution Build Configuration

The `android/build.gradle.dist` file:
- Uses `implementation(name: 'pmfdemo-release', ext: 'aar')` instead of source
- No reference to `src/main/kotlin/` directory
- All functionality preserved via compiled AAR

## Verification

To verify the AAR contains your code:

1. Extract the AAR (it's a zip file):
   ```bash
   cd android/build/outputs/aar
   unzip pmfdemo-release.aar
   ```

2. Check `classes.jar` - it should contain compiled classes
3. Check that `src/` directory is empty or minimal

## Troubleshooting

### Build Fails: "Could not find gradlew"

**Solution**: Copy gradle wrapper from example:
```bash
cp -r example/android/gradle android/
cp example/android/gradlew android/
cp example/android/gradlew.bat android/  # For Windows
chmod +x android/gradlew
```

### AAR Not Found After Build

**Check**:
- Build completed successfully: `./gradlew assembleRelease`
- AAR location: `android/build/outputs/aar/pmfdemo-release.aar`
- File exists: `ls -la android/build/outputs/aar/`

### Client Build Fails: "Could not find pmfdemo-release.aar"

**Solution**: Ensure the AAR is in `dist/android/libs/` directory

### MethodChannel Not Working

**Check**:
- ProGuard rules keep the plugin class
- AAR contains the plugin class
- Method channel name matches: `"pmfdemo"`

## Benefits

✅ **Source Code Protection**: Android Kotlin code is compiled and obfuscated
✅ **Offline Distribution**: No need for Maven repositories
✅ **Full Functionality**: All Flutter MethodChannel calls work normally
✅ **Easy Client Integration**: Standard Flutter plugin usage
✅ **Play Store Compatible**: AAR files work perfectly with Play Store

## Next Steps

After distribution:
1. Test the distribution package with a sample app
2. Verify all methods work correctly
3. Document any client-specific setup requirements
4. Consider versioning your distributions

