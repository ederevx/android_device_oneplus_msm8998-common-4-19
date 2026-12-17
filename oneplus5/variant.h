/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#pragma once

#include <android-base/file.h>

#include <cstdint>
#include <string>
#include <string_view>

namespace oneplus {

enum class Variant {
    Unknown,
    Cheeseburger,
    Dumpling,
};

inline Variant DecodeBoardId(std::string_view data) {
    // qcom,board-id consists of four big-endian 32-bit cells.
    if (data.size() != 4 * sizeof(uint32_t)) {
        return Variant::Unknown;
    }

    const auto* p = reinterpret_cast<const uint8_t*>(data.data()) + 8;
    const uint32_t project = (uint32_t{p[0]} << 24) | (uint32_t{p[1]} << 16) |
                             (uint32_t{p[2]} << 8) | uint32_t{p[3]};

    switch (project) {
        case 16859:
            return Variant::Cheeseburger;
        case 17801:
            return Variant::Dumpling;
        default:
            return Variant::Unknown;
    }
}

inline Variant ReadVariant() {
    std::string data;
    if (!android::base::ReadFileToString(
                "/sys/firmware/devicetree/base/qcom,board-id", &data) &&
        !android::base::ReadFileToString(
                "/proc/device-tree/qcom,board-id", &data)) {
        return Variant::Unknown;
    }

    return DecodeBoardId(data);
}

inline const char* VariantName(Variant variant) {
    switch (variant) {
        case Variant::Cheeseburger:
            return "cheeseburger";
        case Variant::Dumpling:
            return "dumpling";
        default:
            return nullptr;
    }
}

}  // namespace oneplus
