# iOS Framework Build Guide

## Overview

This guide explains how to build and distribute your Flutter plugin with hidden iOS Swift source code.

## How It Works

1. **Build Phase**: Your iOS Swift source code is compiled into a framework (`.framework`)
2. **Distribution Phase**: The distribution package uses the framework instead of source code
3. **Client Usage**: Flutter MethodChannel automatically connects to the plugin in the framework

## Building the iOS Framework

### Prerequisites

- macOS with Xcode installed
- Xcode Command Line Tools: `xcode-select --install`
- Swift compiler available

### Build Command

```bash
./scripts/build_ios_framework.sh
```

This will:
1. Create framework structure
2. Compile Swift code for device (arm64)
3. Compile Swift code for simulator (if possible)
4. Create universal framework (device + simulator)
5. Output: `ios/build/PmfdemoPlugin.framework`

### Manual Build (Alternative)

If the script has issues, you can build using Xcode:

1. Create an Xcode project for the framework
2. Add Swift files to the project
3. Build for "Any iOS Device" and "Any iOS Simulator"
4. Create universal framework using `lipo`

## Distribution Structure

After building, your distribution will have:

```
dist/
├── ios/
│   ├── pmfdemo.podspec          # Uses framework, not source
│   └── Frameworks/
│       └── PmfdemoPlugin.framework  # ✅ Compiled Swift code (hidden)
```

**Note**: The `ios/Classes/` directory is **NOT** included - source is hidden in the framework.

## Podspec Configuration

The distribution podspec (`ios/pmfdemo.podspec.dist`) uses:

```ruby
# Uses framework instead of source files
s.vendored_frameworks = 'Frameworks/PmfdemoPlugin.framework'

# Source files are NOT included
# s.source_files = 'Classes/**/*'  # ❌ REMOVED
```

## Troubleshooting

### Issue: "xcodebuild not found"

**Solution:**
```bash
xcode-select --install
# Or set Xcode path:
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

### Issue: "Swift compilation failed"

**Possible causes:**
1. Missing Flutter dependencies
2. Incorrect SDK path
3. Swift version mismatch

**Solution:**
- Ensure Xcode is properly installed
- Check Swift version: `swift --version`
- Verify iOS SDK: `xcrun --show-sdk-path --sdk iphoneos`

### Issue: "Framework binary not created"

**Solution:**
- Framework structure is created, but binary compilation may need Xcode project
- Consider using Xcode to build the framework manually
- Or use the framework structure with a placeholder (not recommended for production)

### Issue: "Simulator build fails"

**Solution:**
- Device-only framework will work for most cases
- Simulator support is optional
- Universal framework requires both device and simulator builds

## Verification

After building, verify the framework:

```bash
# Check framework structure
ls -la ios/build/PmfdemoPlugin.framework/

# Check binary (if created)
file ios/build/PmfdemoPlugin.framework/PmfdemoPlugin

# Check architectures (if universal)
lipo -info ios/build/PmfdemoPlugin.framework/PmfdemoPlugin
```

## Integration with Distribution Script

The `build_distribution.sh` script automatically:
1. Builds iOS framework (if script exists)
2. Copies framework to distribution
3. Uses distribution podspec
4. Excludes source code

Run:
```bash
./scripts/build_distribution.sh
```

## Benefits

✅ **Source Code Protection**: iOS Swift code is compiled into framework
✅ **Offline Distribution**: No need for source code
✅ **Full Functionality**: All Flutter MethodChannel calls work normally
✅ **Easy Client Integration**: Standard CocoaPods usage
✅ **App Store Compatible**: Frameworks work perfectly with App Store

## Next Steps

1. Build the framework: `./scripts/build_ios_framework.sh`
2. Verify framework structure
3. Run distribution script: `./scripts/build_distribution.sh`
4. Test with a sample Flutter app
5. Deliver to client

