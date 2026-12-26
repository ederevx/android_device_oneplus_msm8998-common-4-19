/*
 * SPDX-FileCopyrightText: 2019-2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/properties.h>
#include <android-base/strings.h>
#include <android/binder_ibinder.h>

#include "KeySwapper.h"

namespace {
constexpr const char kControlPath[] = "/proc/s1302/key_rep";
// Saved swap state, re-applied when the HAL starts. Only written after a
// successful kernel write, so it always matches the last applied state.
constexpr const char kPersistProp[] = "persist.vendor.oneplus.key_swap";
};  // anonymous namespace

namespace aidl {
namespace vendor {
namespace lineage {
namespace touch {

KeySwapper::KeySwapper(bool supported) : supported_(supported) {
    if (!supported_) {
        return;
    }

    const std::string saved = android::base::GetProperty(kPersistProp, "");
    if (saved != "0" && saved != "1") {
        return;  // Never set; leave the kernel default.
    }

    if (!android::base::WriteStringToFile(saved, kControlPath)) {
        PLOG(ERROR) << "Failed to restore " << kControlPath << " to " << saved;
        return;
    }
    LOG(INFO) << "Restored key swap state " << saved << " from " << kPersistProp;
}

bool KeySwapper::isSupported() const {
    return supported_ && access(kControlPath, R_OK | W_OK) == 0;
}

ndk::ScopedAStatus KeySwapper::getEnabled(bool* _aidl_return) {
    if (!isSupported()) {
        *_aidl_return = false;
        return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    std::string buf;
    if (!android::base::ReadFileToString(kControlPath, &buf)) {
        LOG(ERROR) << "Failed to read " << kControlPath;
        *_aidl_return = false;
        return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    *_aidl_return = std::stoi(android::base::Trim(buf)) == 1;
    return ndk::ScopedAStatus::ok();
}

ndk::ScopedAStatus KeySwapper::setEnabled(bool enabled) {
    LOG(INFO) << "setEnabled(" << enabled << ") from pid " << AIBinder_getCallingPid();

    if (!isSupported()) {
        LOG(WARNING) << "setEnabled rejected: " << kControlPath << " not accessible";
        return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    if (!android::base::WriteStringToFile(std::to_string(enabled), kControlPath)) {
        LOG(ERROR) << "Failed to write " << kControlPath;
        return ndk::ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    if (!android::base::SetProperty(kPersistProp, enabled ? "1" : "0")) {
        LOG(ERROR) << "Failed to save key swap state to " << kPersistProp;
    }

    return ndk::ScopedAStatus::ok();
}

}  // namespace touch
}  // namespace lineage
}  // namespace vendor
}  // namespace aidl
