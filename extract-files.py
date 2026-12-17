#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import os
import zipfile

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixup_remove,
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/oneplus/msm8998-common',
    'hardware/qcom-caf/sdm660',
    'hardware/qcom-caf/wlan',
    'hardware/oneplus',
    'vendor/qcom/opensource/commonsys/display',
    'vendor/qcom/opensource/dataservices',
    'vendor/qcom/opensource/display',
]

def lib_fixup_vendor_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}_{partition}' if partition == 'vendor' else None

lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
    (
        'com.qualcomm.qti.dpm.api@1.0',
        'vendor.qti.imsrtpservice@3.0',
    ): lib_fixup_vendor_suffix,
    (
    ): lib_fixup_remove,
}

FACE_LIBS = (
    'libgnustl_shared.so',
    'libSNPE_G.so',
    'libstfaceunlocksnpe.so',
    'libstfaceunlock.so',
)


def fixup_face_resources(ctx, file, file_path, *args, **kwargs):
    tmp = f'{file_path}.tmp'
    with zipfile.ZipFile(file_path) as src, zipfile.ZipFile(tmp, 'w') as dst:
        for info in src.infolist():
            name = info.filename
            is_lib = name.startswith('lib/arm64-v8a/') and os.path.basename(name) in FACE_LIBS
            if not is_lib and not name.startswith('res/raw/st_'):
                continue
            out = zipfile.ZipInfo(name, date_time=(2008, 1, 1, 0, 0, 0))
            out.external_attr = 0o644 << 16
            if is_lib:
                out.compress_type = zipfile.ZIP_STORED
                header = dst.fp.tell() + 30 + len(name.encode())
                pad = (-(header + 4)) % 4096
                out.extra = b'\x35\xd9' + pad.to_bytes(2, 'little') + bytes(pad)
            else:
                out.compress_type = zipfile.ZIP_DEFLATED
            dst.writestr(out, src.read(info))
    os.replace(tmp, file_path)

blob_fixups: blob_fixups_user_type = {
    (
        'system_ext/lib64/lib-imsvideocodec.so',
        'system_ext/lib64/lib-imscamera.so',
    ): blob_fixup()
        .add_needed('libgui_shim.so')
        .replace_needed('libqdMetaData.so', 'libqdMetaData.system.so'),
    'vendor/etc/permissions/com.fingerprints.extension.xml': blob_fixup()
        .binary_regex_replace(b'/system/framework/', b'/vendor/framework/'),
    (
        'vendor/lib/libSonyIMX371RmscLibrary.so',
        'vendor/lib/libmms_gyro_vstab.so',
        'vendor/lib/libmms_gyro_vstab_auth.so',
    ): blob_fixup()
        .replace_needed('libstdc++.so', 'libstdc++_vendor.so'),
    'vendor/lib64/libwvhidl.so': blob_fixup()
        .add_needed('libcrypto_shim.so'),
    'vendor/lib64/libril-qc-hal-qmi.so': blob_fixup()
        .binary_regex_replace(b'android\\.hardware\\.radio\\.config@1\\.0\\.so',
                              b'android.hardware.radio.c_shim@1.0.so')
        .binary_regex_replace(b'android\\.hardware\\.radio\\.config@1\\.1\\.so',
                              b'android.hardware.radio.c_shim@1.1.so')
        .binary_regex_replace(b'android\\.hardware\\.radio\\.config@1\\.2\\.so',
                              b'android.hardware.radio.c_shim@1.2.so'),
    (
        'vendor/lib/libOGLManager.so',
        'vendor/lib64/libOGLManager.so',
    ): blob_fixup()
        .clear_symbol_version('AHardwareBuffer_allocate')
        .clear_symbol_version('AHardwareBuffer_describe')
        .clear_symbol_version('AHardwareBuffer_lock')
        .clear_symbol_version('AHardwareBuffer_release')
        .clear_symbol_version('AHardwareBuffer_unlock'),
    'vendor/lib/libmmcamera_faceproc.so': blob_fixup()
        .clear_symbol_version('__aeabi_memcpy')
        .clear_symbol_version('__aeabi_memset')
        .clear_symbol_version('__gnu_Unwind_Find_exidx'),
    (
        'vendor/lib/libEIS.so',
        'vendor/lib64/libEIS.so',
    ): blob_fixup()
        .add_needed('libsensor1.so'),
    'vendor/etc/faceunlock/resources.zip': blob_fixup()
        .call(fixup_face_resources, need_tmp_dir=False),
}  # fmt: skip

module = ExtractUtilsModule(
    'msm8998-common',
    'oneplus',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
