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

constexpr std::array<const char*, 3> kDirectories = {
        "etc",
        "firmware",
        "usr/keylayout",
};

bool IsDirectory(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISDIR(st.st_mode);
}

bool IsRegularFile(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISREG(st.st_mode);
}

bool IsSelectedLibrary(const std::string& path, const std::string& expected) {
    struct stat actual {};
    struct stat selected {};

    return stat(path.c_str(), &actual) == 0 &&
           stat(expected.c_str(), &selected) == 0 &&
           S_ISREG(actual.st_mode) &&
           S_ISREG(selected.st_mode) &&
           actual.st_dev == selected.st_dev &&
           actual.st_ino == selected.st_ino;
}

bool BindVariantLibraries(const std::string& directory, const std::string& name) {
    const std::string root = "/vendor/" + directory + "/oneplus/";
    const std::string source = root + name;
    const std::string target = root + "selected";

    if (!IsDirectory(source) || !IsDirectory(target)) {
        LOG(ERROR) << "Missing variant library directory: " << source << " or " << target;
        return false;
    }

    if (mount(source.c_str(), target.c_str(), nullptr, MS_BIND, nullptr) != 0) {
        PLOG(ERROR) << "Failed to bind " << source << " on " << target;
        return false;
    }

    struct stat src {};
    struct stat dst {};
    if (stat(source.c_str(), &src) || stat(target.c_str(), &dst) ||
        src.st_dev != dst.st_dev || src.st_ino != dst.st_ino) {
        LOG(ERROR) << "Invalid variant library bind: " << target;
        return false;
    }

    return true;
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

    if (!IsRegularFile(root + "/usr/keylayout/gf_input.kl")) {
        LOG(ERROR) << "Missing mandatory variant file: " << root << "/usr/keylayout/gf_input.kl";
        return false;
    }

    const std::string libRoot = std::string("/vendor/lib/oneplus/") + name;
    const std::string lib64Root = std::string("/vendor/lib64/oneplus/") + name;

    if (!IsRegularFile(libRoot + "/hw/camera.msm8998.so") ||
        !IsRegularFile(lib64Root + "/hw/fingerprint.msm8998.so")) {
        LOG(ERROR) << "Missing variant library payloads for " << name;
        return false;
    }

    if (!IsDirectory(libRoot) || !IsDirectory(lib64Root) ||
        !IsDirectory("/vendor/lib/oneplus/selected") ||
        !IsDirectory("/vendor/lib64/oneplus/selected")) {
        LOG(ERROR) << "Missing variant library directories for " << name;
        return false;
    }

    if (!BindVariantLibraries("lib", name) || !BindVariantLibraries("lib64", name)) {
        return false;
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

    if (!IsSelectedLibrary("/vendor/lib/hw/camera.msm8998.so",
                           libRoot + "/hw/camera.msm8998.so") ||
        !IsSelectedLibrary("/vendor/lib64/hw/fingerprint.msm8998.so",
                           lib64Root + "/hw/fingerprint.msm8998.so")) {
        LOG(ERROR) << "Failed to validate selected libraries for " << name;
        return false;
    }

    return true;
}
