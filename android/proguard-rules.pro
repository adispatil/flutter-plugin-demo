# ProGuard rules for pmfdemo Flutter plugin
# These rules prevent obfuscation of classes from the .aar file

# ============================================
# Keep Plugin Class and Public API (REQUIRED)
# ============================================
# Keep plugin class and all its methods (required for Flutter MethodChannel)
-keep class com.demoplugin.pmf.pmfdemo.PmfdemoPlugin { *; }
-keep class com.demoplugin.pmf.pmfdemo.** { *; }

# Keep Flutter plugin interfaces (REQUIRED for MethodChannel to work)
-keep class io.flutter.embedding.engine.plugins.** { *; }
-keep class io.flutter.plugin.common.** { *; }

# Keep method channel handler methods (REQUIRED)
-keepclassmembers class com.demoplugin.pmf.pmfdemo.PmfdemoPlugin {
    public void onMethodCall(io.flutter.plugin.common.MethodCall, io.flutter.plugin.common.MethodChannel$Result);
    public void onAttachedToEngine(io.flutter.embedding.engine.plugins.FlutterPlugin$FlutterPluginBinding);
    public void onDetachedFromEngine(io.flutter.embedding.engine.plugins.FlutterPlugin$FlutterPluginBinding);
}

# Keep ActivityAware methods (REQUIRED)
-keepclassmembers class com.demoplugin.pmf.pmfdemo.PmfdemoPlugin {
    public void onAttachedToActivity(io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding);
    public void onDetachedFromActivity();
    public void onDetachedFromActivityForConfigChanges();
    public void onReattachedToActivityForConfigChanges(io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding);
}

# Keep native methods (if any)
-keepclasseswithmembernames class com.demoplugin.pmf.pmfdemo.** {
    native <methods>;
}

# ============================================
# Keep Toasty Library Classes
# ============================================
# Keep all classes from toastylibrary-release.aar
# Package: com.aditya.toastylibrary
-keep class com.aditya.toastylibrary.** { *; }
-keepclassmembers class com.aditya.toastylibrary.** { *; }

# Keep all methods and fields
-keepclassmembers class * {
    @com.aditya.toastylibrary.* <methods>;
}

# Keep all classes with @Keep annotation (if library uses it)
-keep @androidx.annotation.Keep class com.aditya.toastylibrary.** { *; }

# Don't warn about missing classes (if library has optional dependencies)
-dontwarn com.aditya.toastylibrary.**

# Keep native methods (if library uses JNI)
-keepclasseswithmembernames class com.aditya.toastylibrary.** {
    native <methods>;
}

# Keep enum classes
-keepclassmembers enum com.aditya.toastylibrary.** {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep Parcelable implementations
-keepclassmembers class com.aditya.toastylibrary.** implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator CREATOR;
}

# Keep Serializable classes
-keepclassmembers class com.aditya.toastylibrary.** implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    !static !transient <fields>;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# Keep R class (if library uses resources)
-keepclassmembers class com.aditya.toastylibrary.R$* {
    public static <fields>;
}

