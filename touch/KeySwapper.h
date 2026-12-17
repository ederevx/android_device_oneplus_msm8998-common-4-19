/*
 * SPDX-FileCopyrightText: 2019-2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#pragma once

#include <aidl/vendor/lineage/touch/BnKeySwapper.h>

namespace aidl {
namespace vendor {
namespace lineage {
namespace touch {

class KeySwapper : public BnKeySwapper {
  public:
    explicit KeySwapper(bool supported);

    ndk::ScopedAStatus getEnabled(bool* _aidl_return) override;
    ndk::ScopedAStatus setEnabled(bool enabled) override;

  private:
    bool isSupported() const;

    const bool supported_;
};

}  // namespace touch
}  // namespace lineage
}  // namespace vendor
}  // namespace aidl
