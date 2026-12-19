/*
   Copyright (C) 2007, The Android Open Source Project
   Copyright (c) 2016, The CyanogenMod Project
   Copyright (c) 2017, The LineageOS Project

   Redistribution and use in source and binary forms, with or without
   modification, are permitted provided that the following conditions are
   met:
    * Redistributions of source code must retain the above copyright
      notice, this list of conditions and the following disclaimer.
    * Redistributions in binary form must reproduce the above
      copyright notice, this list of conditions and the following
      disclaimer in the documentation and/or other materials provided
      with the distribution.
    * Neither the name of The Linux Foundation nor the names of its
      contributors may be used to endorse or promote products derived
      from this software without specific prior written permission.

   THIS SOFTWARE IS PROVIDED "AS IS" AND ANY EXPRESS OR IMPLIED
   WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
   MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT
   ARE DISCLAIMED.  IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS
   BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
   CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
   SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
   BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
   WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE
   OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN
   IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 */

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <sys/types.h>

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/properties.h>
#include <android-base/strings.h>

#include <string>

#define _REALLY_INCLUDE_SYS__SYSTEM_PROPERTIES_H_
#include <sys/_system_properties.h>

#include "../oneplus5/variant.h"
#include "property_service.h"
#include "util.h"
#include "vendor_init.h"

using android::base::Trim;
using android::base::ReadFileToString;

bool property_override(char const prop[], char const value[], bool add = true)
{
    auto pi = (prop_info *) __system_property_find(prop);

    if (pi != nullptr) {
        return __system_property_update(pi, value, strlen(value)) == 0;
    }

    return !add || __system_property_add(prop, strlen(prop), value, strlen(value)) == 0;
}

namespace {

struct VariantProperties {
    const char* device;
    const char* model;
    const char* project;
    const char* display_name;
    const char* description;
    const char* fingerprint;
    const char* modem;
    const char* firmware;
};

bool ApplyVariantProperties(oneplus::Variant variant)
{
    static constexpr VariantProperties kCheeseburger = {
            "OnePlus5",
            "ONEPLUS A5000",
            "16859",
            "OnePlus 5",
            "OnePlus5-user 10 QKQ1.191014.012 2010292059 release-keys",
            "OnePlus/OnePlus5/OnePlus5:10/QKQ1.191014.012/2010292059:user/release-keys",
            "2020-10-29 21:13:56",
            "10.0.1",
    };
    static constexpr VariantProperties kDumpling = {
            "OnePlus5T",
            "ONEPLUS A5010",
            "17801",
            "OnePlus 5T",
            "OnePlus5T-user 10 QKQ1.191014.012 2010292059 release-keys",
            "OnePlus/OnePlus5T/OnePlus5T:10/QKQ1.191014.012/2010292059:user/release-keys",
            "2020-10-29 21:14:55",
            "10.0.1",
    };

    const VariantProperties* props = nullptr;
    switch (variant) {
        case oneplus::Variant::Cheeseburger:
            props = &kCheeseburger;
            break;
        case oneplus::Variant::Dumpling:
            props = &kDumpling;
            break;
        default:
            return false;
    }

    if (!property_override("ro.product.device", props->device) ||
        !property_override("ro.product.name", props->device) ||
        !property_override("ro.product.model", props->model)) {
        return false;
    }

    for (const char* partition : {"system", "system_ext", "product", "vendor", "odm"}) {
        const std::string prefix = std::string("ro.product.") + partition + ".";

        if (!property_override((prefix + "device").c_str(), props->device) ||
            !property_override((prefix + "name").c_str(), props->device) ||
            !property_override((prefix + "model").c_str(), props->model)) {
            return false;
        }
    }

    if (!property_override("ro.build.fingerprint", props->fingerprint)) {
        return false;
    }

    for (const char* partition : {"vendor", "odm", "product", "system_ext"}) {
        const std::string key = std::string("ro.") + partition + ".build.fingerprint";

        if (!property_override(key.c_str(), props->fingerprint)) {
            return false;
        }
    }

    if (!property_override("ro.build.description", props->description) ||
        !property_override("vendor.boot.project_name", props->project) ||
        !property_override("bluetooth.device.default_name", props->display_name) ||
        !property_override("vendor.usb.product_string", props->display_name) ||
        !property_override("ro.build.expect.modem", props->modem) ||
        !property_override("ro.build.expect.firmware", props->firmware)) {
        return false;
    }

    return true;
}

}  // namespace

void init_alarm_boot_properties()
{
    char const *boot_reason_file = "/proc/sys/kernel/boot_reason";
    std::string boot_reason;

    if (ReadFileToString(boot_reason_file, &boot_reason)) {
        /*
         * Setup ro.vendor.alarm_boot value to true when it is RTC triggered boot up
         * For existing PMIC chips, the following mapping applies
         * for the value of boot_reason:
         *
         * 0 -> unknown
         * 1 -> hard reset
         * 2 -> sudden momentary power loss (SMPL)
         * 3 -> real time clock (RTC)
         * 4 -> DC charger inserted
         * 5 -> USB charger inserted
         * 6 -> PON1 pin toggled (for secondary PMICs)
         * 7 -> CBLPWR_N pin toggled (for external power supply)
         * 8 -> KPDPWR_N pin toggled (power key pressed)
         */
        if (Trim(boot_reason) == "0") {
            property_override("ro.boot.bootreason", "invalid");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "1") {
            property_override("ro.boot.bootreason", "hard_reset");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "2") {
            property_override("ro.boot.bootreason", "smpl");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "3") {
            property_override("ro.vendor.alarm_boot", "true");
            // disable boot animation for RTC wakeup
            property_override("debug.sf.nobootanimation", "1");
        }
        else if (Trim(boot_reason) == "4") {
            property_override("ro.boot.bootreason", "dc_chg");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "5") {
            property_override("ro.boot.bootreason", "usb_chg");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "6") {
            property_override("ro.boot.bootreason", "pon1");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "7") {
            property_override("ro.boot.bootreason", "cblpwr");
            property_override("ro.vendor.alarm_boot", "false");
        }
        else if (Trim(boot_reason) == "8") {
            property_override("ro.boot.bootreason", "kpdpwr");
            property_override("ro.vendor.alarm_boot", "false");
        }
    }
    else {
        LOG(ERROR) << "Unable to read bootreason from " << boot_reason_file;
    }
}

void vendor_load_properties() {
    LOG(INFO) << "Loading vendor specific properties";
    init_alarm_boot_properties();

    if (!android::base::GetBoolProperty("ro.vendor.oneplus.unified", false)) {
        return;
    }

    if (android::init::IsRecoveryMode()) {
        return;
    }

    const auto variant = oneplus::ReadVariant();
    const char* name = oneplus::VariantName(variant);

    if (name == nullptr) {
        property_override("ro.vendor.oneplus.variant_status", "invalid_board_id");
#ifdef ONEPLUS_VARIANT_NONFATAL
        LOG(ERROR) << "Invalid or unsupported OnePlus board ID";
        return;
#else
        LOG(FATAL) << "Invalid or unsupported OnePlus board ID";
#endif
    }

    const bool applied = ApplyVariantProperties(variant);
    const bool variant_set = applied &&
            property_override("ro.vendor.oneplus.variant", name);
    if (!applied || !variant_set) {
        const std::string status = std::string("variant_failed:") + name;
        property_override("ro.vendor.oneplus.variant_status", status.c_str());
#ifdef ONEPLUS_VARIANT_NONFATAL
        LOG(ERROR) << "Failed to initialize OnePlus variant " << name;
        return;
#else
        LOG(FATAL) << "Failed to initialize OnePlus variant " << name;
#endif
    }

    property_override("ro.vendor.oneplus.variant_status", "ok");
}
