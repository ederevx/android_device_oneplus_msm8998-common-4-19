#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Device uses high-density artwork where available
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Boot animation
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 1920

# Unified product marker used by libinit
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.oneplus.unified=true

# Overlay conditional static RROs
PRODUCT_PACKAGES += \
    Oneplus5CheeseburgerKeyHandlerResTarget \
    Oneplus5CheeseburgerLineagePlatformRes \
    Oneplus5CheeseburgerSettingsLineageRes \
    Oneplus5CheeseburgerSettingsProviderResTarget \
    Oneplus5CheeseburgerSettingsResTarget \
    Oneplus5CheeseburgerWifiOverlay \
    Oneplus5DumplingFrameworksResTarget \
    Oneplus5DumplingKeyHandlerResTarget \
    Oneplus5DumplingLineagePlatformRes \
    Oneplus5DumplingSettingsProviderResTarget \
    Oneplus5DumplingSettingsResTarget \
    Oneplus5DumplingSystemUIResTarget \
    Oneplus5DumplingWifiOverlay

# Init
PRODUCT_PACKAGES += \
    init.target.oneplus5.rc

# Touch
PRODUCT_PACKAGES += \
    vendor.lineage.touch-service.oneplus5

# Unified vendor prebuilts
PRODUCT_SOONG_NAMESPACES += \
    device/oneplus/msm8998-common/oneplus5/prebuilts

$(call soong_config_set_bool,oneplus5,unified,true)

# Variant-specific vendor payloads
include device/oneplus/msm8998-common/oneplus5/vendor-files.mk
include device/oneplus/msm8998-common/oneplus5/vendor-modules.mk

# Inherit from oneplus msm8998-common
$(call inherit-product, device/oneplus/msm8998-common/common.mk)
