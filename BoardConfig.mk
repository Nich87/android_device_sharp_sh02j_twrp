# SHARP AQUOS EVER SH-02J, stock 03.00.08, ARM32 / non-A/B.
DEVICE_PATH := device/sharp/sh02j
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_USES_64_BIT_BINDER := false
TARGET_BOARD_PLATFORM := msm8937
TARGET_BOOTLOADER_BOARD_NAME := msm8937
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Preserve the complete stock zImage, including its appended device trees.
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
BOARD_KERNEL_BASE := 0x80000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_SECOND_OFFSET := 0x00f00000
BOARD_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS := --kernel_offset $(BOARD_KERNEL_OFFSET) --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --second_offset $(BOARD_SECOND_OFFSET) --tags_offset $(BOARD_TAGS_OFFSET) --os_version 8.0.0 --os_patch_level 2019-07-01
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 androidboot.console=ttyHSL0 androidboot.hardware=qcom user_debug=30 msm_rtb.filter=0x237 ehci-hcd.park=3 androidboot.bootdevice=7824900.sdhci lpm_levels.sleep_disabled=1 earlycon=msm_hsl_uart,0x78B0000 androidboot.flash.locked=1 rcupdate.rcu_expedited=1 vmalloc=400M buildvariant=eng androidboot.selinux=permissive androidboot.sh02j_twrp=1

BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_HAS_NO_SELECT_BUTTON := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
BOARD_HAS_NO_REAL_SDCARD := false
BOARD_SUPPRESS_SECURE_ERASE := true

RECOVERY_VARIANT := twrp
TW_THEME := portrait_hdpi
TW_DEVICE_VERSION := SH02J-unofficial
TARGET_RECOVERY_PIXEL_FORMAT := RGBA_8888
RECOVERY_GRAPHICS_USE_LINELENGTH := true
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128
TW_NO_SCREEN_BLANK := true
TW_NO_REBOOT_BOOTLOADER := true
TW_NO_USB_STORAGE := true
TW_EXCLUDE_MTP := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INPUT_BLACKLIST := "hbtp_vm"

# The stock vendor fstab uses forceencrypt with the dedicated metadata
# partition. Build TWRP's FDE support so /data is handled as encrypted rather
# than being probed as an unencrypted ext4 volume. A live password/decryption
# test is still required on the handset.
TW_INCLUDE_CRYPTO := true
# The Oreo FDE footer is serviced by the stock system vold/keymaster stack.
# Include TWRP's recovery-side service wrappers so hwservicemanager,
# servicemanager, qseecomd, keymaster-3-0 and vold can be started after
# system/vendor mount.
TW_CRYPTO_USE_SYSTEM_VOLD := hwservicemanager servicemanager qseecomd keymaster-3-0
TW_CRYPTO_SYSTEM_VOLD_MOUNT := vendor firmware
TW_EXCLUDE_ENCRYPTED_BACKUPS := true
TW_EXCLUDE_PYTHON := true
TW_EXCLUDE_NANO := true
TW_EXCLUDE_BASH := true
TW_INCLUDE_NTFS_3G := false
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := en
TW_INCLUDE_REPACKTOOLS := false
TW_USE_TOOLBOX := true

TARGET_RECOVERY_DEVICE_DIRS += $(DEVICE_PATH)
