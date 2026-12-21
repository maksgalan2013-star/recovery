# === Vendor-блобы для FBE-дешифровки ===
# Всё, что положишь в vendor_recovery/ (с сохранением относительных путей),
# уедет в ramdisk recovery как /vendor/...
# Наполнение (из распакованного vendor):
#   bin/hw/android.hardware.security.keymint-service-hn
#   bin/hw/android.hardware.gatekeeper@1.0-service
#   bin/hw/vendor.honor.hardware.libteec@3.0-service
#   bin/teecd  bin/teeauthd
#   lib64/libteec-3-0.so  lib64/libtee-*  (все что найдешь)
#   lib64/hw/android.hardware.gatekeeper@1.0-impl*.so
#   lib64/*keymint*  lib64/*keymaster*  lib64/*gatekeeper*
#   etc/libteec/  (если есть)
ifneq ($(wildcard $(LOCAL_PATH)/vendor_recovery),)
PRODUCT_COPY_FILES += \
    $(foreach f,$(shell find $(LOCAL_PATH)/vendor_recovery -type f),$(f):$(TARGET_RECOVERY_ROOT_OUT)/vendor/$(subst $(LOCAL_PATH)/vendor_recovery/,,$(f)))
endif

# === Recovery init: старт keymint/gatekeeper/TEE для дешифровки /data ===
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init.recovery.mt6768.rc:$(TARGET_RECOVERY_ROOT_OUT)/init.recovery.mt6768.rc

# === Props recovery ===
PRODUCT_PROPERTY_OVERRIDES += \
    ro.crypto.type=file \
    ro.crypto.state=encrypted \
    ro.crypto.volume.filenames_mode=aes-256-cts \
    ro.minui.pixel_format=RGBX_8888