# Unofficial SH-02J recovery only. Not an Android system product.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_minimal.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, vendor/omni/config/common.mk)
$(call inherit-product, device/sharp/sh02j/device.mk)

PRODUCT_DEVICE := sh02j
PRODUCT_NAME := omni_sh02j
PRODUCT_BRAND := SHARP
PRODUCT_MODEL := SH-02J
PRODUCT_MANUFACTURER := SHARP
PRODUCT_RELEASE_NAME := sh02j
