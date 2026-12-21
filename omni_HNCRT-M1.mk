$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(LOCAL_DIR)/device.mk)

PRODUCT_NAME := omni_HNCRT-M1
PRODUCT_DEVICE := HNCRT-M1
PRODUCT_BRAND := HONOR
PRODUCT_MODEL := CRT-LX1
PRODUCT_MANUFACTURER := HONOR