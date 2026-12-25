#
# Unified MiuiCamera / Leica Camera ROM integration (stub APK + shared libs)
# Works with both Stock 6.4 (MiuiCamera_Stock64_breeze.apk) and Nezha 6.7 (MiuiCamera_Nezha67_breeze.apk)
#

CAMERA_PATH := vendor/xiaomi/breeze-camera

PRODUCT_SOONG_NAMESPACES += $(CAMERA_PATH)

PRODUCT_PACKAGES += \
    MiuiCamera \
    com.qti.feature2.gs.netrani \
    libhidltransport \
    libhidltransport.xiaomi \
    libcamera_algoup_jni.xiaomi \
    libcamera_mianode_jni.xiaomi \
    libcameraimpl \
    libcameramind \
    libopencl-camera \
    libcameradngimpl \
    libcameraopt \
    libcameraopt_jni \
    libmicampostproc_client \
    libmodemenhance_aidl_client \
    libmqsas \
    vendor.xiaomi.hardware.campostproc@1.0-system_ext

# Device Features
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/proprietary/product/etc/device_features/breeze.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/breeze.xml \
    $(CAMERA_PATH)/proprietary/product/etc/device_features/breeze_in.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/breeze_in.xml \
    $(CAMERA_PATH)/proprietary/product/etc/device_features/breeze_p_in.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/breeze_p_in.xml \
    $(CAMERA_PATH)/proprietary/product/etc/device_features/breeze_in_pa.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/breeze_in_pa.xml \
    $(CAMERA_PATH)/proprietary/product/etc/device_features/breeze_in_global.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/breeze_in_global.xml

# Permissions, Whitelist, Public Libraries
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/proprietary/system_ext/etc/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-miuicamera.xml \
    $(CAMERA_PATH)/proprietary/system_ext/etc/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/public.libraries-xiaomi.txt \
    $(CAMERA_PATH)/proprietary/etc/sysconfig/hiddenapi-package-whitelist-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/hiddenapi-package-whitelist-miuicamera.xml

# Tuned Media Profiles (30Mbps 1080p MP4/EIS, 98 JPEG)
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/proprietary/vendor/etc/media_profiles_ravelin.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_ravelin.xml

# Priv-app JNI Libraries
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcamera_algoup_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcamera_algoup_jni.xiaomi.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcamera_mianode_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcamera_mianode_jni.xiaomi.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcameraimpl.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcameraimpl.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcameramind.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcameramind.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libopencl-camera.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libopencl-camera.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcameraopt.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcameraopt.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libcameraopt_jni.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libcameraopt_jni.so \
    $(CAMERA_PATH)/proprietary/system_ext/priv-app/MiuiCamera/lib/arm64/libhidltransport.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/libhidltransport.so

# Vendor & System Properties
PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.android.camera \
    camera.aux.packagelist=com.android.camera,org.lineageos.aperture \
    vendor.camera.aux.packagelist=com.android.camera,org.lineageos.aperture \
    media.settings.xml=/vendor/etc/media_profiles_ravelin.xml

PRODUCT_SYSTEM_PROPERTIES += \
    camera.disable_zsl_mode=0
