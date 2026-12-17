/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "vendor_overlay.h"

#include <android-base/logging.h>

#include <sys/mount.h>
#include <sys/stat.h>

#include <array>
#include <string>

namespace {

constexpr std::array<const char*, 5> kDirectories = {
        "etc",
        "lib",
        "lib64",
        "firmware",
        "usr/keylayout",
};

constexpr std::array<const char*, 3> kMandatoryFiles = {
        "lib/hw/camera.msm8998.so",
        "lib64/hw/fingerprint.msm8998.so",
        "usr/keylayout/gf_input.kl",
};

bool IsDirectory(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISDIR(st.st_mode);
}

bool IsRegularFile(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISREG(st.st_mode);
}

}  // namespace

bool MountVariantVendorFiles(oneplus::Variant variant) {
    const char* name = oneplus::VariantName(variant);
    if (name == nullptr) {
        return false;
    }

    const std::string root = std::string("/vendor/oneplus/") + name;

    for (const char* directory : kDirectories) {
        const std::string source = root + "/" + directory;
        const std::string target = std::string("/vendor/") + directory;

        if (!IsDirectory(source) || !IsDirectory(target)) {
            LOG(ERROR) << "Missing vendor overlay directory: " << source << " or " << target;
            return false;
        }
    }

    for (const char* file : kMandatoryFiles) {
        const std::string path = root + "/" + file;
        if (!IsRegularFile(path)) {
            LOG(ERROR) << "Missing mandatory variant file: " << path;
            return false;
        }
    }

    for (const char* directory : kDirectories) {
        const std::string source = root + "/" + directory;
        const std::string target = std::string("/vendor/") + directory;
        const std::string options = "lowerdir=" + source + ":" + target;

        if (mount("overlay", target.c_str(), "overlay", MS_RDONLY | MS_NODEV | MS_NOSUID,
                  options.c_str()) != 0) {
            PLOG(ERROR) << "Failed to mount variant overlay on " << target;
            return false;
        }
    }

    return true;
}
