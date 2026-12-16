#
# Copyright (C) 2020 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

# Release name
PRODUCT_RELEASE_NAME := a22x

# Inherit common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/samsung/a22x/device.mk)

# Charger
PRODUCT_PACKAGES += \
    charger_res_images

# Recovery root overlay (fstab, twrp.flags, init scripts, ueventd, tools)
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/a22x/recovery/root,recovery/root)

# Device identity (must come after all inclusions)
PRODUCT_NAME := twrp_a22x
PRODUCT_DEVICE := a22x
PRODUCT_MODEL := SM-A226B
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung
