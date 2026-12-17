# Copyright (C) 2020 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0

PRODUCT_RELEASE_NAME := a22x

$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

$(call inherit-product, device/samsung/a22x/device.mk)

PRODUCT_PACKAGES += \
    charger_res_images

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/a22x/recovery/root,recovery/root)

PRODUCT_NAME := twrp_a22x
PRODUCT_DEVICE := a22x
PRODUCT_MODEL := SM-A226B
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung
