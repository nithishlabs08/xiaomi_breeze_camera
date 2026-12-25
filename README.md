# xiaomi_breeze_camera (`vendor/xiaomi/breeze-camera`)

Unified AOSP / LineageOS / crDroid vendor camera tree for **Xiaomi Redmi 13 5G / POCO M6 Plus 5G (`breeze`)**.

## What is included

- **Signed `MiuiCamera` Stub APK** (`8.3 KB`, `com.android.camera`, `versionCode=1`, `hasCode=false`, no launcher icon) in `proprietary/system_ext/priv-app/MiuiCamera/MiuiCamera.apk`.
- **Shared native & JNI libraries** (`system_ext/lib64/*.so`, `system/lib64/libhidltransport.so`, `MiuiCamera/lib/arm64/*.so`).
- **Patched Qualcomm vendor lib** (`proprietary/vendor/lib64/com.qti.feature2.gs.netrani.so` — fixes `ExtSkipPreviewFrame` null-pointer `SIGSEGV`).
- **Device features & permissions**: `breeze*.xml`, `privapp-permissions-miuicamera.xml`, `public.libraries-xiaomi.txt`, `hiddenapi-package-whitelist-miuicamera.xml`, and tuned `media_profiles_ravelin.xml` (`30 Mbps` `1080p` MP4/EIS, `98` JPEG).

## Usage

1. Inherit in your device tree:
   ```makefile
   $(call inherit-product, vendor/xiaomi/breeze-camera/breeze-camera.mk)
   ```
2. Install either standalone APK (both signed with the same `gcam.jks` certificate as the inbuilt stub, so **no root** is required):
   - **Stock HyperOS 3.0 MiuiCamera (`6.4.000320.1`)**
   - **Nezha Leica Camera (`6.7.000710.0`)**
