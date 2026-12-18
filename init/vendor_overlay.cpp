/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "vendor_overlay.h"

#include <android-base/logging.h>

#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

#include <array>
#include <string>

namespace {

constexpr std::array<const char*, 3> kDirectories = {
        "etc",
        "firmware",
        "usr/keylayout",
};

constexpr unsigned kCheeseburger = 1;
constexpr unsigned kDumpling = 2;
constexpr unsigned kBoth = kCheeseburger | kDumpling;

struct VariantLibrary {
    const char* directory;
    const char* relative;
    unsigned variants;
};

constexpr VariantLibrary kLibraries[] = {
#include "variant_libraries.inc"
};

static_assert(sizeof(kLibraries) / sizeof(kLibraries[0]) == 63);

bool IsDirectory(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISDIR(st.st_mode);
}

bool IsRegularFile(const std::string& path) {
    struct stat st {};
    return lstat(path.c_str(), &st) == 0 && S_ISREG(st.st_mode);
}

bool IsCanonicalLink(const std::string& path, const std::string& target) {
    struct stat st {};
    if (lstat(path.c_str(), &st) != 0 || !S_ISLNK(st.st_mode)) {
        return false;
    }

    std::string value(target.size() + 1, '\0');
    const ssize_t length = readlink(path.c_str(), value.data(), value.size());

    return length == static_cast<ssize_t>(target.size()) &&
           value.compare(0, target.size(), target) == 0;
}

bool IsVariantPayload(const std::string& path, bool available) {
    struct stat st {};

    if (lstat(path.c_str(), &st) != 0 || !S_ISREG(st.st_mode)) {
        return false;
    }

    return available ? st.st_size > 0 : st.st_size == 0;
}

bool IsSelectedLibrary(const std::string& path, const std::string& expected) {
    struct stat actual {};
    struct stat payload {};

    return stat(path.c_str(), &actual) == 0 &&
           lstat(expected.c_str(), &payload) == 0 &&
           S_ISREG(actual.st_mode) &&
           S_ISREG(payload.st_mode) &&
           actual.st_dev == payload.st_dev &&
           actual.st_ino == payload.st_ino;
}

bool ValidateLibraries(oneplus::Variant variant, const char* name, bool mounted) {
    const unsigned selected =
            variant == oneplus::Variant::Cheeseburger ? kCheeseburger : kDumpling;

    for (const auto& library : kLibraries) {
        const std::string base = std::string("/vendor/") + library.directory + "/";
        const std::string canonical = base + library.relative;
        const std::string target = base + "oneplus/selected/" + library.relative;
        const std::string expected = base + "oneplus/" + name + "/" + library.relative;
        const bool available = (library.variants & selected) != 0;

        if (!IsCanonicalLink(canonical, target)) {
            LOG(ERROR) << "Invalid canonical library link " << canonical;
            return false;
        }

        if (!IsVariantPayload(expected, available)) {
            LOG(ERROR) << "Invalid variant payload " << expected
                       << " available=" << available;
            return false;
        }

        if (mounted && !IsSelectedLibrary(canonical, expected)) {
            LOG(ERROR) << "Incorrect selected library " << canonical
                       << " expected " << expected;
            return false;
        }
    }

    return true;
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
        if (umount(target.c_str()) != 0) {
            PLOG(ERROR) << "Failed to undo variant bind " << target;
        }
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

    if (!IsDirectory("/vendor/oneplus") || !IsDirectory(root) ||
        !IsDirectory(root + "/usr") || !IsDirectory("/vendor/usr")) {
        LOG(ERROR) << "Invalid vendor overlay directories for " << name;
        return false;
    }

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
    if (!IsDirectory("/vendor/lib") || !IsDirectory("/vendor/lib64") ||
        !IsDirectory("/vendor/lib/hw") || !IsDirectory("/vendor/lib64/hw") ||
        !IsDirectory("/vendor/lib/oneplus") || !IsDirectory("/vendor/lib64/oneplus") ||
        !IsDirectory(libRoot) || !IsDirectory(lib64Root) ||
        !IsDirectory(libRoot + "/hw") || !IsDirectory(lib64Root + "/hw") ||
        !IsDirectory("/vendor/lib/oneplus/selected") ||
        !IsDirectory("/vendor/lib64/oneplus/selected")) {
        LOG(ERROR) << "Missing variant library directories for " << name;
        return false;
    }

    if (!ValidateLibraries(variant, name, false)) {
        return false;
    }

    std::array<std::string, 5> mounted;
    size_t count = 0;

    const auto rollback = [&]() {
        while (count != 0) {
            const auto& target = mounted[--count];
            if (umount(target.c_str()) != 0) {
                PLOG(ERROR) << "Failed to undo variant mount " << target;
            }
        }
        return false;
    };

    for (const char* directory : {"lib", "lib64"}) {
        if (!BindVariantLibraries(directory, name)) {
            return rollback();
        }

        mounted[count++] =
                std::string("/vendor/") + directory + "/oneplus/selected";
    }

    if (!ValidateLibraries(variant, name, true)) {
        return rollback();
    }

    for (const char* directory : kDirectories) {
        const std::string source = root + "/" + directory;
        const std::string target = std::string("/vendor/") + directory;
        const std::string options = "lowerdir=" + source + ":" + target;

        if (mount("overlay", target.c_str(), "overlay",
                  MS_RDONLY | MS_NODEV | MS_NOSUID,
                  options.c_str()) != 0) {
            PLOG(ERROR) << "Failed to mount variant overlay on " << target;
            return rollback();
        }

        mounted[count++] = target;
    }

    LOG(INFO) << "Validated 63 selected libraries for " << name;
    return true;
}
