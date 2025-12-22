#!/bin/bash
# Build distribution package with hidden Android source code
# This script builds an obfuscated AAR and creates a distribution package
# that uses the AAR instead of source code

set -e

echo "=========================================="
echo "Building Distribution Package"
echo "Android source code will be hidden in AAR"
echo "=========================================="
echo ""

# 1. Build obfuscated AAR from source (if not already built)
echo "Step 1: Checking for obfuscated AAR..."
cd android

# Check if AAR already exists
if [ -f "build/outputs/aar/pmfdemo-release.aar" ]; then
    echo "✅ AAR already exists: android/build/outputs/aar/pmfdemo-release.aar"
    echo "   Skipping build step..."
    cd ..
else
    echo "Building obfuscated AAR from Android source..."

# Check if gradle wrapper directory exists
if [ ! -d "./gradle/wrapper" ]; then
    echo "⚠️  Gradle wrapper not found in android directory"
    if [ -d "../example/android/gradle/wrapper" ]; then
        echo "   Copying gradle wrapper from example directory..."
        mkdir -p ./gradle
        cp -r ../example/android/gradle/wrapper ./gradle/ 2>/dev/null || true
        echo "✅ Gradle wrapper copied"
    fi
fi

# Check if gradlew exists, if not try to copy from example
if [ ! -f "./gradlew" ]; then
    echo "⚠️  gradlew not found in android directory"
    if [ -f "../example/android/gradlew" ]; then
        echo "   Copying gradlew from example directory..."
        cp ../example/android/gradlew . 2>/dev/null || true
        cp ../example/android/gradlew.bat . 2>/dev/null || true
        chmod +x ./gradlew 2>/dev/null || true
        echo "✅ gradlew copied"
    fi
fi

# Build the AAR
if [ ! -f "./gradlew" ]; then
    # If still no gradlew, try system gradle
    echo "   Trying system gradle..."
    if command -v gradle &> /dev/null; then
        gradle clean assembleRelease
    else
        echo "❌ ERROR: No gradle found. Please:"
        echo "   1. Copy gradlew from example/android/ to android/"
        echo "   2. Or install Gradle and use: gradle clean assembleRelease"
        exit 1
    fi
else
    ./gradlew clean assembleRelease
fi

    if [ ! -f "build/outputs/aar/pmfdemo-release.aar" ]; then
        echo "❌ ERROR: AAR file not found at android/build/outputs/aar/pmfdemo-release.aar"
        echo "   Please build manually: cd android && ./gradlew assembleRelease"
        exit 1
    fi

    echo "✅ AAR built successfully: android/build/outputs/aar/pmfdemo-release.aar"
    cd ..
fi

# 2. Create distribution directory
DIST_DIR="dist"
echo ""
echo "Step 2: Creating distribution directory..."
rm -rf $DIST_DIR
mkdir -p $DIST_DIR

# 3. Copy pubspec.yaml (required for Flutter plugin)
echo "Step 3: Copying pubspec.yaml..."
cp pubspec.yaml $DIST_DIR/

# 4. Copy Dart code (public API)
echo "Step 4: Copying Dart code (public API)..."
mkdir -p $DIST_DIR/lib
cp lib/pmfdemo.dart $DIST_DIR/lib/
cp lib/pmfdemo_platform_interface.dart $DIST_DIR/lib/
cp lib/pmfdemo_method_channel.dart $DIST_DIR/lib/

# 5. Setup Android distribution (using AAR, not source)
echo "Step 5: Setting up Android distribution (using AAR instead of source)..."
mkdir -p $DIST_DIR/android/libs

# Copy the compiled obfuscated AAR
cp android/build/outputs/aar/pmfdemo-release.aar $DIST_DIR/android/libs/
echo "✅ Copied obfuscated AAR to distribution"

# Copy toasty library AAR (if it exists)
if [ -f "android/libs/toastylibrary-release.aar" ]; then
    cp android/libs/toastylibrary-release.aar $DIST_DIR/android/libs/
    echo "✅ Copied toastylibrary-release.aar to distribution"
else
    echo "⚠️  Warning: toastylibrary-release.aar not found in android/libs/"
    echo "   Make sure to include it in the distribution if needed"
fi

# Copy build.gradle that uses AAR instead of source
cp android/build.gradle.dist $DIST_DIR/android/build.gradle
echo "✅ Copied distribution build.gradle (uses AAR, not source)"

# Copy ProGuard rules
cp android/proguard-rules.pro $DIST_DIR/android/
echo "✅ Copied ProGuard rules"

# 6. Remove source code from distribution
# DO NOT copy: android/src/main/kotlin/ (source is hidden in AAR)
echo ""
echo "✅ Android source code is NOT included in distribution"
echo "   (All code is compiled and obfuscated in the AAR)"

# 7. Build iOS Framework (if applicable)
echo ""
echo "Step 6: Building iOS framework..."
if [ -d "ios/Classes" ]; then
    if [ -f "scripts/build_ios_framework.sh" ]; then
        echo "   Building iOS framework from Swift source..."
        ./scripts/build_ios_framework.sh
        
        if [ -d "ios/build/PmfdemoPlugin.framework" ]; then
            echo "✅ iOS framework built successfully"
        else
            echo "⚠️  Warning: iOS framework build may have failed"
            echo "   Framework not found at ios/build/PmfdemoPlugin.framework"
        fi
    else
        echo "⚠️  iOS framework build script not found"
        echo "   iOS source code will be included (not hidden)"
    fi
fi

# 8. Copy iOS distribution files
echo ""
echo "Step 7: Setting up iOS distribution..."
mkdir -p $DIST_DIR/ios

# Copy framework if built (source is hidden in framework)
if [ -d "ios/build/PmfdemoPlugin.framework" ]; then
    mkdir -p $DIST_DIR/ios/Frameworks
    cp -r ios/build/PmfdemoPlugin.framework $DIST_DIR/ios/Frameworks/
    echo "✅ Copied iOS framework (Swift source code is hidden)"
    
    # Use distribution podspec (uses framework, not source)
    if [ -f "ios/pmfdemo.podspec.dist" ]; then
        cp ios/pmfdemo.podspec.dist $DIST_DIR/ios/pmfdemo.podspec
        echo "✅ Copied distribution podspec (uses framework)"
    else
        echo "⚠️  Warning: Distribution podspec not found, using regular podspec"
        cp ios/pmfdemo.podspec $DIST_DIR/ios/
    fi
    
    # DO NOT copy Classes directory - source is hidden in framework
    echo "✅ iOS source code is NOT included in distribution"
    echo "   (All code is compiled in the framework)"
else
    # Fallback: copy source if framework not built (not recommended for distribution)
    if [ -d "ios/Classes" ]; then
        cp -r ios/Classes $DIST_DIR/ios/ 2>/dev/null || true
        echo "⚠️  iOS source code included (framework not built)"
        echo "   ⚠️  WARNING: Source code is exposed!"
    fi
    if [ -f "ios/pmfdemo.podspec" ]; then
        cp ios/pmfdemo.podspec $DIST_DIR/ios/
        echo "✅ Copied iOS podspec"
    fi
fi

# Copy iOS resources if they exist
if [ -d "ios/Resources" ]; then
    cp -r ios/Resources $DIST_DIR/ios/ 2>/dev/null || true
    echo "✅ Copied iOS Resources"
fi

# 9. Copy documentation (optional)
echo ""
echo "Step 8: Copying documentation..."
if [ -f "LICENSE" ]; then
    cp LICENSE $DIST_DIR/
    echo "✅ Copied LICENSE"
fi
if [ -f "README.md" ]; then
    cp README.md $DIST_DIR/
    echo "✅ Copied README.md"
fi

# 10. Create a README for distribution
echo ""
echo "Step 9: Creating distribution README..."
cat > $DIST_DIR/DISTRIBUTION_README.md << 'EOF'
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
EOF
echo "✅ Created DISTRIBUTION_README.md"

# Summary
echo ""
echo "=========================================="
echo "✅ Distribution package created successfully!"
echo "=========================================="
echo ""
echo "Location: $DIST_DIR/"
echo ""
echo "Distribution structure:"
echo "  ✅ lib/ (Dart code - public API)"
echo "  ✅ android/libs/pmfdemo-release.aar (compiled, obfuscated)"
echo "  ✅ android/build.gradle (uses AAR, not source)"
echo "  ❌ android/src/ (NOT included - source hidden)"
echo ""
echo "Client can use this plugin normally - all methods work via MethodChannel!"
echo ""
echo "To deliver to client:"
echo "  1. Zip the '$DIST_DIR' folder"
echo "  2. Send to client"
echo "  3. Client adds to pubspec.yaml: path: ./path/to/pmfdemo-dist"
echo ""

