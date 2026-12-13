# ==============================================================================
# VBAN Receptor - R8 / ProGuard Rules
# ==============================================================================

# Preserve source file names and line numbers for readable stack traces
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Preserve generic signatures, inner classes, and annotations
-keepattributes Signature,InnerClasses,EnclosingMethod,*Annotation*

# ------------------------------------------------------------------------------
# JNI Bridge & Native Data Models (app/src/main/cpp/src/jni_bridge.cpp)
# ------------------------------------------------------------------------------

# NativeTelemetry is resolved via FindClass("com/vban/receptor/native/NativeTelemetry")
# and instantiated via GetMethodID(..., "<init>", "(IIIJJFFFFFJJ)V") in JNI_OnLoad.
-keep class com.vban.receptor.native.NativeTelemetry {
    public <init>(int, int, int, long, long, float, float, float, float, float, long, long);
    <fields>;
    <methods>;
}

# NativeVbanEngine holds all JNI external declarations bound to exported C symbols
# (Java_com_vban_receptor_native_NativeVbanEngine_*).
-keep class com.vban.receptor.native.NativeVbanEngine {
    public static final com.vban.receptor.native.NativeVbanEngine INSTANCE;
    native <methods>;
}

# Keep all native method names and parameter/return class names in descriptors
-keepclasseswithmembernames,includedescriptorclasses class * {
    native <methods>;
}

# ------------------------------------------------------------------------------
# Oboe / Prefab Native Audio Library
# ------------------------------------------------------------------------------
-keep class com.google.oboe.** { *; }
-dontwarn com.google.oboe.**

# ------------------------------------------------------------------------------
# Android Manifest Components & Service Binder
# ------------------------------------------------------------------------------
-keep class com.vban.receptor.MainActivity { *; }

-keep class com.vban.receptor.service.VbanPlaybackService { *; }
-keep class com.vban.receptor.service.VbanPlaybackService$* { *; }
