#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from oneplus msm8998-common
include device/oneplus/msm8998-common/BoardConfigCommon.mk

DEVICE_PATH := device/oneplus/msm8998-common

# Assertions
TARGET_OTA_ASSERT_DEVICE := cheeseburger,OnePlus5,oneplus5,dumpling,OnePlus5T,oneplus5t
TARGET_ANDROID_INFO_EXTRA_FILE := $(DEVICE_PATH)/configs/oneplus5/android-info-extra.txt

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/oneplus5/vendor
