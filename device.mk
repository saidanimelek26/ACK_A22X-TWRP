#
# Copyright (C) 2020 The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/samsung/a22x

# Dynamic partitions (super: system, vendor, product, odm)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETROFIT_DYNAMIC_PARTITIONS := false

# fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.0-impl-mock \
    fastbootd

# GKI vendor modules, built out-of-tree against the GKI KMI.
# prepare-twrp-prebuilts.sh populates prebuilt/vendor_modules from
# ../gki/out/vendor-ramdisk; these land in /lib/modules in recovery.
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,device/samsung/a22x/prebuilt/vendor_modules,recovery/root/lib/modules)
