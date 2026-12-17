# Copyright (C) 2020 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := device/samsung/a22x

PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETROFIT_DYNAMIC_PARTITIONS := false

PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.0-impl-mock \
    fastbootd

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/a22x/prebuilt/vendor_modules,recovery/root/lib/modules)
