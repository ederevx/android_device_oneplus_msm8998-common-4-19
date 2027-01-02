#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from common OnePlus 5 series device
$(call inherit-product, device/oneplus/msm8998-common/unified.mk)

INFINITY_BUILD_TYPE := UNOFFICIAL
INFINITY_MAINTAINER := ederevx

ifeq ($(wildcard vendor/infinity-priv/keys/keys.mk),)
    $(error Missing Infinity private signing configuration)
endif

ifeq ($(wildcard vendor/lineage-priv/keys/releasekey.pk8),)
    $(error Missing private release key)
endif

ifeq ($(wildcard vendor/lineage-priv/keys/releasekey.x509.pem),)
    $(error Missing release certificate)
endif

# Inherit some common Infinity stuff.
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)

ifneq ($(PRODUCT_NO_CAMERA),true)
PRODUCT_PACKAGES += \
    OnePlusAperture
endif

PRODUCT_NAME := infinity_oneplus5
PRODUCT_DEVICE := oneplus5
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OnePlus 5 / 5T

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

TARGET_VENDOR := oneplus
