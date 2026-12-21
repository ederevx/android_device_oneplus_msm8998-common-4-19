#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Variant-specific non-ELF vendor payloads staged for overlayfs
PRODUCT_COPY_FILES += \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_General_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_General_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Global_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Global_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Handset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Handset_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Headset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Headset_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_Speaker_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_Speaker_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/MTP/MTP_workspaceFile.qwsp:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/MTP/MTP_workspaceFile.qwsp \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/acdbdata/adsp_avs_config.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/acdbdata/adsp_avs_config.acdb \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/camera/imx350_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/camera/imx350_chromatix.xml \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/camera/imx398_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/camera/imx398_chromatix.xml \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_0_60fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_0_60fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_1080p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_1080p_video_1_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_4k_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_4k_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_720p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_720p_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/oneplus5_vstab_db_720p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/oneplus5_vstab_db_720p_video_1_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/qdcm_calib_data_samsung_s6e3fa5_1080p_cmd_mode_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/qdcm_calib_data_samsung_s6e3fa5_1080p_cmd_mode_dsi_panel.xml \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/etc/qdcm_calib_data_samsung_s6e3fa6_1080p_cmd_mode_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/qdcm_calib_data_samsung_s6e3fa6_1080p_cmd_mode_dsi_panel.xml \
    vendor/oneplus/msm8998-common/oneplus5/cheeseburger/proprietary/vendor/firmware/tfa98xx.cnt:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/firmware/tfa98xx.cnt \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/audio/audio_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/audio_tuning_mixer.txt \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/default_volume_tables.xml \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/audio/mixer_paths_tasha.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/mixer_paths_tasha.xml \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/keylayout/gf_input.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/gf_input.kl \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/keylayout/fpc1020.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/fpc1020.kl \
    device/oneplus/msm8998-common/oneplus5/cheeseburger/keylayout/synaptics_s3320.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/usr/keylayout/synaptics_s3320.kl \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Bluetooth_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_General_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_General_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Global_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Global_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Handset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Handset_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Hdmi_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Headset_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Headset_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_Speaker_cal.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_Speaker_cal.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/MTP/MTP_workspaceFile.qwsp:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/MTP/MTP_workspaceFile.qwsp \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/acdbdata/adsp_avs_config.acdb:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/acdbdata/adsp_avs_config.acdb \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/camera/imx376k_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/imx376k_chromatix.xml \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/camera/imx398_chromatix.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/imx398_chromatix.xml \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_0_60fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_0_60fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_1080p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_1080p_video_1_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_4k_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_4k_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_720p_video_0_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_720p_video_0_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/etc/oneplus5T_vstab_db_720p_video_1_30fps.config:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/oneplus5T_vstab_db_720p_video_1_30fps.config \
    vendor/oneplus/msm8998-common/oneplus5/dumpling/proprietary/vendor/firmware/tfa98xx.cnt:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/firmware/tfa98xx.cnt \
    device/oneplus/msm8998-common/oneplus5/dumpling/audio/audio_tuning_mixer.txt:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/audio_tuning_mixer.txt \
    device/oneplus/msm8998-common/oneplus5/dumpling/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/default_volume_tables.xml \
    device/oneplus/msm8998-common/oneplus5/dumpling/audio/mixer_paths_tasha.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/mixer_paths_tasha.xml \
    device/oneplus/msm8998-common/oneplus5/dumpling/keylayout/gf_input.kl:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/usr/keylayout/gf_input.kl \
    device/oneplus/msm8998-common/oneplus5/dumpling/camera/camera_config.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/dumpling/etc/camera/camera_config.xml \
    device/oneplus/msm8998-common/oneplus5/vintf/vendor.lineage.touch-keys.xml:$(TARGET_COPY_OUT_VENDOR)/oneplus/cheeseburger/etc/vintf/manifest/vendor.lineage.touch-keys.xml

# Ensure the keylayout mount target exists in the base vendor image
PRODUCT_COPY_FILES += \
    device/oneplus/msm8998-common/oneplus5/keylayout.mountpoint:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/keylayout.mountpoint
