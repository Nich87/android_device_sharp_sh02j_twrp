LOCAL_PATH := device/sharp/sh02j
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.qcom.rc:recovery/root/init.recovery.qcom.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:recovery/root/init.recovery.usb.rc \
    $(LOCAL_PATH)/recovery/root/fstab.qcom:recovery/root/fstab.qcom \
    bootable/recovery/crypto/vold_decrypt/init.recovery.vold_decrypt.keymaster-3-0.rc:root/init.recovery.vold_decrypt.keymaster-3-0.rc \
    $(LOCAL_PATH)/recovery/root/sbin/rebootsystem.sh:recovery/root/sbin/rebootsystem.sh

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.secure=0 \
    ro.debuggable=1 \
    persist.sys.usb.config=adb \
    ro.twrp.device=sh02j

# Optional host ADB public key. When present, require ADB key authentication
# without relying on /data.
ifneq ($(wildcard $(LOCAL_PATH)/prebuilt/adb_keys),)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/adb_keys:recovery/root/adb_keys
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=1
else
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=0
endif
