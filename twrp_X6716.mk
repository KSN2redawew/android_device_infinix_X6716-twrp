# Release name
PRODUCT_RELEASE_NAME := X6716
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# Installs gsi keys into ramdisk, to boot a developer GSI with verified boot.
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

# Inherit from our custom product configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from TECNO-LE7n device
$(call inherit-product, device/infinix/X6716/device.mk)

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := X6716
PRODUCT_NAME := twrp_X6716
PRODUCT_BRAND := infinix
PRODUCT_MODEL := infinix-X6716
PRODUCT_MANUFACTURER := Transsion
