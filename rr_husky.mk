#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Pixel Essentials flags must precede the RR common product.
TARGET_ENABLE_RR_PIXEL_AUDIO := true
TARGET_ENABLE_RR_PIXEL_HAPTICS := true
TARGET_ENABLE_RR_PIXEL_ADAPTIVE := true

# Inherit some common stuff
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := husky
DEVICE_PATH := device/google/shusky
VENDOR_PATH := vendor/google/husky
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)
$(call inherit-product, vendor/google/faceunlock/config.mk)

# setup dalvik vm configs.
$(call inherit-product, frameworks/native/build/phone-xhdpi-12288-dalvik-heap.mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := rr_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2992
TARGET_SCREEN_WIDTH := 1344

RR_MAINTAINER := Jrcable2
WITH_GMS := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_BLUR := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_INCLUDE_LIVE_WALLPAPERS := true

# Opt in to the managed Pixel presets in Display > Colors.
TARGET_ENABLE_RR_PIXEL_COLOR_PRESETS := true
include frameworks/base/rr/pixel-colors/enable.mk

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="husky-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildSystemDesc="generic_system_google-user 17 CP3A.261005.005 16271449 release-keys" \
    BuildFingerprint=google/husky/husky:17/CP3A.261005.005/16271449:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CP3A.261005.005/16271449:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)
