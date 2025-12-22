# ProGuard Rules for pmfdemo Plugin

## Overview

ProGuard rules have been configured to prevent obfuscation of classes from the `toastylibrary-release.aar` file. These rules ensure that all classes from the `.aar` file are preserved during the release build process.

## Configuration

### 1. ProGuard Rules File

**Location:** `android/proguard-rules.pro`

**Content:**
- Keeps all classes from `com.aditya.toastylibrary` package
- Prevents obfuscation of methods, fields, and classes
- Preserves native methods, enums, Parcelable, and Serializable implementations

### 2. Build Configuration

**Location:** `android/build.gradle`

**Configuration:**
```gradle
android {
    // ...
    
    // ProGuard rules for this plugin
    // These rules will be merged into client apps' ProGuard configuration
    consumerProguardFiles 'proguard-rules.pro'
}
```

## How It Works

### For Flutter Plugins

When you use `consumerProguardFiles`:
- ✅ Rules are automatically included in client apps
- ✅ No manual configuration needed by clients
- ✅ Rules are merged when client builds release APK
- ✅ Works seamlessly with ProGuard/R8

### What Gets Protected

**All classes from `com.aditya.toastylibrary` package:**
- ✅ All classes: `com.aditya.toastylibrary.**`
- ✅ All class members: Methods, fields, constructors
- ✅ Native methods (JNI)
- ✅ Enum classes
- ✅ Parcelable implementations
- ✅ Serializable classes
- ✅ R classes (if library uses resources)

## Rules Breakdown

### Keep All Classes
```proguard
-keep class com.aditya.toastylibrary.** { *; }
```
Prevents all classes from being obfuscated or removed.

### Keep Class Members
```proguard
-keepclassmembers class com.aditya.toastylibrary.** { *; }
```
Preserves all methods and fields within classes.

### Keep Native Methods
```proguard
-keepclasseswithmembernames class com.aditya.toastylibrary.** {
    native <methods>;
}
```
Ensures JNI methods are not renamed (required for native code).

### Keep Enums
```proguard
-keepclassmembers enum com.aditya.toastylibrary.** {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
```
Preserves enum values() and valueOf() methods.

### Don't Warn
```proguard
-dontwarn com.aditya.toastylibrary.**
```
Suppresses warnings about missing classes (for optional dependencies).

## Client Impact

### Automatic Inclusion

**Clients don't need to do anything!**

When clients build their release APK:
1. ✅ Plugin's ProGuard rules are automatically included
2. ✅ Rules are merged with client's ProGuard rules
3. ✅ .aar classes are protected automatically
4. ✅ No manual configuration required

### How It Works in Client Apps

```
Client App Build
    │
    ├── Client's proguard-rules.pro
    ├── Plugin's proguard-rules.pro (automatically included) ✅
    └── Other plugins' ProGuard rules
        │
        └── All merged during build
```

## Verification

### Test Release Build

To verify ProGuard rules work:

```bash
# Build release APK
flutter build apk --release

# Or build App Bundle
flutter build appbundle --release
```

### Check ProGuard Output

After building, check the ProGuard mapping file:
```
build/app/outputs/mapping/release/mapping.txt
```

Search for `com.aditya.toastylibrary` - classes should NOT be obfuscated.

## Customization

### If You Need to Keep Specific Classes Only

Instead of keeping all classes, you can be more selective:

```proguard
# Keep only specific classes
-keep class com.aditya.toastylibrary.ToastHelper { *; }

# Keep only public API
-keep public class com.aditya.toastylibrary.** { *; }
```

### If Library Uses Reflection

If the library uses reflection extensively:

```proguard
# Keep all classes and members
-keepclassmembers class com.aditya.toastylibrary.** {
    *;
}

# Keep annotations
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes Exceptions
```

## Troubleshooting

### Classes Still Being Obfuscated

**Check:**
1. ✅ `consumerProguardFiles` is in plugin's `build.gradle`
2. ✅ `proguard-rules.pro` file exists in `android/` directory
3. ✅ Client builds with `--release` flag
4. ✅ ProGuard/R8 is enabled in client's build

### Runtime Errors After Release Build

**Symptoms:**
- App crashes with `ClassNotFoundException`
- Methods not found errors
- Reflection errors

**Solution:**
- Verify ProGuard rules are included
- Check mapping.txt for obfuscated class names
- Add more specific keep rules if needed

## Best Practices

### For Plugin Developers

1. ✅ Always include ProGuard rules for external .aar dependencies
2. ✅ Test release builds to verify rules work
3. ✅ Document any special ProGuard requirements
4. ✅ Keep rules minimal but comprehensive

### For Clients

1. ✅ Test release builds thoroughly
2. ✅ Verify all plugin features work in release mode
3. ✅ Check for crashes that might indicate ProGuard issues
4. ✅ Report any ProGuard-related issues to plugin maintainer

## Summary

✅ **ProGuard rules configured** in `android/proguard-rules.pro`  
✅ **Automatically included** via `consumerProguardFiles`  
✅ **All .aar classes protected** from obfuscation  
✅ **No client configuration needed** - works automatically

