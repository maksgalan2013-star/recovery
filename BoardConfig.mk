# === Platform ===
TARGET_BOARD_PLATFORM := mt6768
TARGET_BOOTLOADER_BOARD_NAME := mt6768
TARGET_NO_BOOTLOADER := true

# === Arch ===
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := cortex-a53
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := cortex-a53

# === Kernel: prebuilt из стокового recovery_a (CI сам положит в prebuilt/) ===
-include $(LOCAL_PATH)/offsets.mk
TARGET_PREBUILT_KERNEL := $(LOCAL_PATH)/prebuilt/kernel
BOARD_PREBUILT_DTBIMAGE_DIR := $(LOCAL_PATH)/prebuilt/dtb
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2 loop.max_part=7 firmware_class.path=/vendor/firmware console=tty0 vmalloc=400M swiotlb=noforce has_battery_removed=0
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_HEADER_VERSION)

# === Dynamic partitions / Virtual A/B ===
BOARD_SUPER_PARTITION_SIZE := 8808038400
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 8803844096
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext vendor product odm cust product_h preas preavs version preload
BOARD_VIRTUAL_AB_ENABLED := true
BOARD_USES_METADATA_PARTITION := true

# === Filesystems ===
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4

# === AVB ===
BOARD_AVB_ENABLE := true

# === Recovery ===
TARGET_RECOVERY_FSTAB := $(LOCAL_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
PLATFORM_VERSION := 14
PLATFORM_SECURITY_PATCH := 2026-11-01
BOARD_HAS_NO_SELECT_BUTTON := true
BOARD_SUPPRESS_SECURE_ERASE := true
RECOVERY_SDCARD_ON_DATA := true
TW_LOAD_VENDOR_MODULES := true

# === TWRP/OrangeFox UI ===
TW_THEME := portrait_hdpi
TW_Y_OFFSET := 54
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 160
TW_DEFAULT_LANGUAGE := ru
TW_EXTRA_LANGUAGES := true

# === Crypto (FBE v2 + metadata) ===
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_USE_FSCRYPT_POLICY := 2
TW_INCLUDE_FBE_METADATA_DECRYPT := true
# battery level straight from /sys/class/power_supply
TW_USE_LEGACY_BATTERY_SERVICES := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true
TW_INCLUDE_REPACKTOOLS := true
TW_HAS_MTP := true

-include $(LOCAL_PATH)/FoxBoardConfig.mk 
# === Display / TWRP theme === 
TARGET_SCREEN_HEIGHT := 2388 
TARGET_SCREEN_WIDTH := 1080 
TW_THEME := portrait_hdpi 
TARGET_SCREEN_HEIGHT := 2388 
TARGET_SCREEN_WIDTH := 1080 
TW_THEME := portrait_hdpi 
