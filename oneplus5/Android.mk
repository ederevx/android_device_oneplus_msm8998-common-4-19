#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),oneplus5)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_camera.msm8998
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := camera.msm8998.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/hw/camera.msm8998.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib/hw
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libhardware \
    libutils \
    libcutils \
    libsync \
    libmmcamera_interface \
    libmmjpeg_interface \
    libui \
    libcamera_metadata \
    libqdMetaData \
    libqservice \
    libbinder \
    libopcamera_native_modules \
    libopposfr \
    libEIS \
    libOGLManager \
    libDeVIS \
    libVDDualCameraBlurlessAPI \
    libbase \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libSonyIMX350PdafLibrary
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libSonyIMX350PdafLibrary.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libSonyIMX350PdafLibrary.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libstdc++_vendor \
    libm \
    libc \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libactuator_lc898217xc_imx350
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libactuator_lc898217xc_imx350.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libactuator_lc898217xc_imx350.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_1536x866_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_1536x866_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_1536x866_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_2304x1300_30fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_2304x1300_30fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_2304x1300_30fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_2304x1300_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_2304x1300_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_2304x1300_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_2592x1940_24fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_2592x1940_24fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_2592x1940_24fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_4160x3120_30fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_4160x3120_30fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_4160x3120_30fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_4608x3456_27fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_4608x3456_27fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_4608x3456_27fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_3a_5184x3880_30fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_3a_5184x3880_30fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_3a_5184x3880_30fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_common
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_common.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_common.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_1536x866_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_1536x866_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_1536x866_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_2304x1300_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_2304x1300_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_2304x1300_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_4160x3120_30fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_4160x3120_30fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_4160x3120_30fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_4160x3120_30fps_snapshot_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_4160x3120_30fps_snapshot_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_4160x3120_30fps_snapshot_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_4608x3456_27fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_4608x3456_27fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_4608x3456_27fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_4608x3456_27fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_4608x3456_27fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_4608x3456_27fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_5184x3880_30fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_5184x3880_30fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_5184x3880_30fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_cpp_5184x3880_30fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_cpp_5184x3880_30fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_cpp_5184x3880_30fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_isp_1536x866_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_isp_1536x866_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_isp_1536x866_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_isp_2304x1300_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_isp_2304x1300_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_isp_2304x1300_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_isp_4160x3120_30fps_snapshot_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_isp_4160x3120_30fps_snapshot_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_isp_4160x3120_30fps_snapshot_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_isp_4608x3456_27fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_isp_4608x3456_27fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_isp_4608x3456_27fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_isp_5184x3880_30fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_isp_5184x3880_30fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_isp_5184x3880_30fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx350_postproc
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx350_postproc.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx350_postproc.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx371_cpp_640x480_30fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx371_cpp_640x480_30fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx371_cpp_640x480_30fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx398_3a_3264x2448_24fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_3a_3264x2448_24fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx398_3a_3264x2448_24fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx398_3a_wechat_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_3a_wechat_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx398_3a_wechat_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx398_isp_zsl_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_isp_zsl_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx398_isp_zsl_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libchromatix_imx398_preview_1080p_cpp
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_preview_1080p_cpp.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libchromatix_imx398_preview_1080p_cpp.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera2_iface_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_iface_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera2_iface_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    oneplus5_cheeseburger_libmmcamera2_mct \
    libmmcamera2_isp_modules \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera2_imglib_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_imglib_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera2_imglib_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    oneplus5_cheeseburger_libmmcamera2_mct \
    libmmcamera_imglib \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera2_mct
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_mct.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera2_mct.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera2_sensor_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_sensor_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera2_sensor_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    oneplus5_cheeseburger_libmmcamera2_mct \
    libz \
    libxml2 \
    libmmcamera_dbg \
    liblog \
    libmmcamera_pdaf \
    libmmcamera_pdafcamif \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera2_stats_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_stats_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera2_stats_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    oneplus5_cheeseburger_libmmcamera2_mct \
    libmmcamera2_stats_lib \
    libmmcamera2_stats_algorithm \
    libxml2 \
    libutils \
    libmmcamera_dbg \
    liblog \
    libhidlbase \
    libhidltransport \
    android.frameworks.sensorservice@1.0 \
    libmmcamera2_is \
    libsensor1 \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera_imx350
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera_imx350.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera_imx350.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    liblog \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera_imx350_gt24c64ass_eeprom
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera_imx350_gt24c64ass_eeprom.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera_imx350_gt24c64ass_eeprom.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    liblog \
    libmmcamera_eeprom_util \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_libmmcamera_imx398
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera_imx398.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib/libmmcamera_imx398.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_cheeseburger_fingerprint.msm8998
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := fingerprint.msm8998.so
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/cheeseburger/proprietary/vendor/lib64/hw/fingerprint.msm8998.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/cheeseburger/lib64/hw
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libhidlbase \
    libhidltransport \
    libutils \
    libbinder \
    libhardware \
    fp_hal_extension \
    libQSEEComAPI \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_camera.msm8998
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := camera.msm8998.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/hw/camera.msm8998.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib/hw
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libhardware \
    libutils \
    libcutils \
    libsync \
    libmmcamera_interface \
    libmmjpeg_interface \
    libui \
    libcamera_metadata \
    libqdMetaData \
    libqservice \
    libbinder \
    libopcamera_native_modules \
    libopposfr \
    libEIS \
    libOGLManager \
    libDeVIS \
    libVDDualCameraBlurlessAPI \
    libbase \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libactuator_lc898217xc_imx376k
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libactuator_lc898217xc_imx376k.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libactuator_lc898217xc_imx376k.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_1840x1380_30fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_1840x1380_30fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_1840x1380_30fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_2592x1458_120fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_2592x1458_120fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_2592x1458_120fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_2592x1458_60fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_2592x1458_60fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_2592x1458_60fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_2592x1940_30fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_2592x1940_30fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_2592x1940_30fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_2592x1940_30fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_2592x1940_30fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_2592x1940_30fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_3a_2592x1940_30fps_preview_wechat
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_3a_2592x1940_30fps_preview_wechat.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_3a_2592x1940_30fps_preview_wechat.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_common
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_common.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_common.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1458_120fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1458_120fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1458_120fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1458_60fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1458_60fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1458_60fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1940_24fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1940_24fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1940_24fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1940_24fps_snapshot_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1940_24fps_snapshot_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1940_24fps_snapshot_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1940_30fps_preview
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1940_30fps_preview.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1940_30fps_preview.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_cpp_2592x1940_30fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_cpp_2592x1940_30fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_cpp_2592x1940_30fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_isp_2592x1458_120fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_isp_2592x1458_120fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_isp_2592x1458_120fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_isp_2592x1458_60fps_video
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_isp_2592x1458_60fps_video.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_isp_2592x1458_60fps_video.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_isp_2592x1940_24fps_snapshot_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_isp_2592x1940_24fps_snapshot_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_isp_2592x1940_24fps_snapshot_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_isp_2592x1940_30fps_snapshot
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_isp_2592x1940_30fps_snapshot.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_isp_2592x1940_30fps_snapshot.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx376k_postproc
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx376k_postproc.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx376k_postproc.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx398_3a_4608x3456_30fps_preview_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_3a_4608x3456_30fps_preview_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx398_3a_4608x3456_30fps_preview_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libchromatix_imx398_cpp_4608x3456_snapshot_bokeh
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libchromatix_imx398_cpp_4608x3456_snapshot_bokeh.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libchromatix_imx398_cpp_4608x3456_snapshot_bokeh.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera2_iface_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_iface_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera2_iface_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    oneplus5_dumpling_libmmcamera2_mct \
    libmmcamera2_isp_modules \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera2_imglib_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_imglib_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera2_imglib_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    oneplus5_dumpling_libmmcamera2_mct \
    libmmcamera_imglib \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera2_mct
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_mct.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera2_mct.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libcutils \
    libmmcamera_dbg \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera2_sensor_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_sensor_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera2_sensor_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    oneplus5_dumpling_libmmcamera2_mct \
    libz \
    libxml2 \
    libmmcamera_dbg \
    liblog \
    libmmcamera_pdaf \
    libmmcamera_pdafcamif \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera2_stats_modules
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera2_stats_modules.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera2_stats_modules.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    oneplus5_dumpling_libmmcamera2_mct \
    libmmcamera2_stats_lib \
    libmmcamera2_stats_algorithm \
    libxml2 \
    libutils \
    libmmcamera_dbg \
    liblog \
    libhidlbase \
    libhidltransport \
    android.frameworks.sensorservice@1.0 \
    libmmcamera2_is \
    libsensor1 \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libmmcamera_imx398
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libmmcamera_imx398.so
LOCAL_MULTILIB := 32
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib/libmmcamera_imx398.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_fingerprint.msm8998
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := fingerprint.msm8998.so
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib64/hw/fingerprint.msm8998.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib64/hw
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    oneplus5_dumpling_libgf_hal \
    liblog \
    libbinder \
    libhardware \
    libutils \
    oneplus5_dumpling_libgoodixfingerprintd_binder \
    fp_hal_extension \
    vendor.oneplus.fingerprint.extension@1.0 \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libgf_ca
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libgf_ca.so
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib64/libgf_ca.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib64
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libQSEEComAPI \
    liblog \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libgf_hal
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libgf_hal.so
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib64/libgf_hal.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib64
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    oneplus5_dumpling_libgf_ca \
    libhardware \
    liblog \
    libbinder \
    libutils \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := oneplus5_dumpling_libgoodixfingerprintd_binder
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_OWNER := oneplus
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_SUFFIX := .so
LOCAL_INSTALLED_MODULE_STEM := libgoodixfingerprintd_binder.so
LOCAL_MULTILIB := 64
LOCAL_PREBUILT_MODULE_FILE := vendor/oneplus/dumpling/proprietary/vendor/lib64/libgoodixfingerprintd_binder.so
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/oneplus/dumpling/lib64
LOCAL_STRIP_MODULE := false
LOCAL_SHARED_LIBRARIES := \
    libbinder \
    liblog \
    libhardware \
    libutils \
    oneplus5_dumpling_libgf_hal \
    oneplus5_dumpling_libgf_ca \
    libc++ \
    libc \
    libm \
    libdl
include $(BUILD_PREBUILT)

endif
