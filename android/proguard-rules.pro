# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in /usr/local/Cellar/android-sdk/24.3.3/tools/proguard/proguard-android.txt
# You can edit the include path and order by changing the proguardFiles
# directive in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# react-native-reanimated
-keep class com.swmansion.reanimated.** { *; }
-keep class com.facebook.react.turbomodule.** { *; }

# Add any project specific keep options here:

# ─────────────────────────────────────────────────────────────
# Room + WorkManager (obligatorio con R8 activado)
# Room localiza su implementación por nombre de clase via reflexion:
# androidx.work.impl.WorkDatabase_Impl debe conservarse.
# Sin estas reglas la app crashea al abrir con:
#   Failed to create an instance of class androidx.work.impl.WorkDatabase
# ─────────────────────────────────────────────────────────────
-keep class androidx.room.** { *; }
-keep class * extends androidx.room.RoomDatabase { *; }
-keep @androidx.room.Entity class * { *; }
-keep @androidx.room.Dao class * { *; }
-keep @androidx.room.Database class * { *; }
-dontwarn androidx.room.**

-keep class androidx.work.** { *; }
-keep class * extends androidx.work.Worker { *; }
-keep class * extends androidx.work.ListenableWorker { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keep class androidx.work.impl.** { *; }
-dontwarn androidx.work.**

-keep class androidx.startup.** { *; }
-keep class * implements androidx.startup.Initializer { *; }

# SQLite nativo usado por Room
-keep class net.sqlcipher.** { *; }
-dontwarn net.sqlcipher.**
-keep class androidx.sqlite.** { *; }
-dontwarn androidx.sqlite.**

# Expo Modules / JSI
-keep class expo.modules.** { *; }
-dontwarn expo.modules.**
-keep class com.facebook.hermes.** { *; }
-keep class com.facebook.jni.** { *; }
