#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Variant-specific non-ELF vendor payloads staged for overlayfs
PRODUCT_COPY_FILES += \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_General_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_General_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Global_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Global_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Handset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Handset_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Headset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Headset_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Speaker_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Speaker_cal.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_workspaceFile.qwsp:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_workspaceFile.qwsp \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/acdbdata/adsp_avs_config.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/adsp_avs_config.acdb \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/camera/imx350_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/camera/imx350_chromatix.xml \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/camera/imx398_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/camera/imx398_chromatix.xml \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_0_30fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_0_60fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_0_60fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_1_30fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_4k_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_4k_video_0_30fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_720p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_720p_video_0_30fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_720p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_720p_video_1_30fps.config \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/qdcm_calib_data_samsung_s6e3fa5_1080p_cmd_mode_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/qdcm_calib_data_samsung_s6e3fa5_1080p_cmd_mode_dsi_panel.xml \
    vendor/oneplus/cheeseburger/proprietary/vendor/etc/qdcm_calib_data_samsung_s6e3fa6_1080p_cmd_mode_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/qdcm_calib_data_samsung_s6e3fa6_1080p_cmd_mode_dsi_panel.xml \
    vendor/oneplus/cheeseburger/proprietary/vendor/firmware/tfa98xx.cnt:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/firmware/tfa98xx.cnt \
    device/oneplus/cheeseburger/audio/audio_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/audio_tuning_mixer.txt \
    device/oneplus/cheeseburger/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/default_volume_tables.xml \
    device/oneplus/cheeseburger/audio/mixer_paths_tasha.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/mixer_paths_tasha.xml \
    device/oneplus/cheeseburger/keylayout/gf_input.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/gf_input.kl \
    device/oneplus/cheeseburger/keylayout/fpc1020.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/fpc1020.kl \
    device/oneplus/cheeseburger/keylayout/synaptics_s3320.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/synaptics_s3320.kl \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_General_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_General_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Global_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Global_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Handset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Handset_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Headset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Headset_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Speaker_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Speaker_cal.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_workspaceFile.qwsp:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_workspaceFile.qwsp \
    vendor/oneplus/dumpling/proprietary/vendor/etc/acdbdata/adsp_avs_config.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/adsp_avs_config.acdb \
    vendor/oneplus/dumpling/proprietary/vendor/etc/camera/imx376k_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/imx376k_chromatix.xml \
    vendor/oneplus/dumpling/proprietary/vendor/etc/camera/imx398_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/imx398_chromatix.xml \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_0_30fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_0_60fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_0_60fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_1_30fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_4k_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_4k_video_0_30fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_720p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_720p_video_0_30fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_720p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_720p_video_1_30fps.config \
    vendor/oneplus/dumpling/proprietary/vendor/firmware/tfa98xx.cnt:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/firmware/tfa98xx.cnt \
    device/oneplus/dumpling/audio/audio_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/audio_tuning_mixer.txt \
    device/oneplus/dumpling/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/default_volume_tables.xml \
    device/oneplus/dumpling/audio/mixer_paths_tasha.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/mixer_paths_tasha.xml \
    device/oneplus/dumpling/keylayout/gf_input.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/usr/keylayout/gf_input.kl \
    device/oneplus/dumpling/camera/camera_config.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/camera_config.xml \
    device/oneplus/msm8998-common/oneplus5/vintf/vendor.lineage.touch-keys.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/vintf/manifest/vendor.lineage.touch-keys.xml

# Ensure the keylayout and selected library mount targets exist in the base vendor image
PRODUCT_COPY_FILES += \
    device/oneplus/msm8998-common/oneplus5/keylayout.mountpoint:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/keylayout.mountpoint \
    device/oneplus/msm8998-common/oneplus5/library.mountpoint:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/selected/library.mountpoint \
    device/oneplus/msm8998-common/oneplus5/library.mountpoint:$(TARGET_COPY_OUT_VENDOR)/lib64/oneplus/selected/library.mountpoint
# Inert markers for variant payloads unavailable on the other board.
PRODUCT_COPY_FILES += \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libSonyIMX350PdafLibrary.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libactuator_lc898217xc_imx350.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_1536x866_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_2304x1300_30fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_2304x1300_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_2592x1940_24fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_4160x3120_30fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_4608x3456_27fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_3a_5184x3880_30fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_common.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_1536x866_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_2304x1300_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_4160x3120_30fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_4160x3120_30fps_snapshot_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_4608x3456_27fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_4608x3456_27fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_5184x3880_30fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_cpp_5184x3880_30fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_isp_1536x866_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_isp_2304x1300_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_isp_4160x3120_30fps_snapshot_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_isp_4608x3456_27fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_isp_5184x3880_30fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx350_postproc.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx371_cpp_640x480_30fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx398_3a_3264x2448_24fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx398_3a_wechat_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx398_isp_zsl_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libchromatix_imx398_preview_1080p_cpp.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libmmcamera_imx350.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/dumpling/libmmcamera_imx350_gt24c64ass_eeprom.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libactuator_lc898217xc_imx376k.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_1840x1380_30fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_2592x1458_120fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_2592x1458_60fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_2592x1940_30fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_2592x1940_30fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_3a_2592x1940_30fps_preview_wechat.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_common.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1458_120fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1458_60fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1940_24fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1940_24fps_snapshot_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1940_30fps_preview.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_cpp_2592x1940_30fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_isp_2592x1458_120fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_isp_2592x1458_60fps_video.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_isp_2592x1940_24fps_snapshot_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_isp_2592x1940_30fps_snapshot.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx376k_postproc.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx398_3a_4608x3456_30fps_preview_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib/oneplus/cheeseburger/libchromatix_imx398_cpp_4608x3456_snapshot_bokeh.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib64/oneplus/cheeseburger/libgf_ca.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib64/oneplus/cheeseburger/libgf_hal.so \
    device/oneplus/msm8998-common/oneplus5/library.unavailable:$(TARGET_COPY_OUT_VENDOR)/lib64/oneplus/cheeseburger/libgoodixfingerprintd_binder.so
