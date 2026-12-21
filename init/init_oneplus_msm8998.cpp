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
#include <sys/system_properties.h>
#include <sys/types.h>

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/properties.h>
#include <android-base/strings.h>

#include <string>

#define _REALLY_INCLUDE_SYS__SYSTEM_PROPERTIES_H_
#include <sys/_system_properties.h>

#include "../include/oneplus5/variant.h"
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
    const char* product;
    const char* stock_name;
    const char* model;
    const char* description;
    const char* fingerprint;
    const char* project;
    const char* display_name;
    const char* modem;
    const char* firmware;
};

std::string VariantFingerprint(const VariantProperties* props)
{
    const std::string base_fingerprint = android::base::GetProperty("ro.build.fingerprint", "");
    const auto brand_end = base_fingerprint.find('/');
    const auto product_end = base_fingerprint.find('/', brand_end + 1);
    const auto suffix = base_fingerprint.find(':', product_end + 1);
    if (brand_end == std::string::npos || product_end == std::string::npos ||
        suffix == std::string::npos) {
        return "";
    }

    return base_fingerprint.substr(0, brand_end) + "/" + props->product + "/" + props->device +
           base_fingerprint.substr(suffix);
}

std::string VariantFlavor(const VariantProperties* props)
{
    const std::string base_flavor = android::base::GetProperty("ro.build.flavor", "");
    const auto separator = base_flavor.find('-');
    if (separator == std::string::npos) {
        return std::string(props->product);
    }

    return std::string(props->product) + base_flavor.substr(separator);
}

bool ApplyVariantProperties(oneplus::Variant variant)
{
    static constexpr VariantProperties kCheeseburger = {
            "cheeseburger",
            "lineage_cheeseburger",
            "OnePlus5",
            "ONEPLUS A5000",
            "OnePlus5-user 10 QKQ1.191014.012 2010292059 release-keys",
            "OnePlus/OnePlus5/OnePlus5:10/QKQ1.191014.012/2010292059:user/release-keys",
            "16859",
            "OnePlus 5",
            "2020-10-29 21:13:56",
            "10.0.1",
    };
    static constexpr VariantProperties kDumpling = {
            "dumpling",
            "lineage_dumpling",
            "OnePlus5T",
            "ONEPLUS A5010",
            "OnePlus5T-user 10 QKQ1.191014.012 2010292059 release-keys",
            "OnePlus/OnePlus5T/OnePlus5T:10/QKQ1.191014.012/2010292059:user/release-keys",
            "17801",
            "OnePlus 5T",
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

    const std::string system_fingerprint = VariantFingerprint(props);
    const std::string flavor = VariantFlavor(props);
    bool applied = true;
    const auto set_property = [&applied](const std::string& key, const std::string& value) {
        if (value.empty() || !property_override(key.c_str(), value.c_str())) {
            LOG(ERROR) << "Failed to set property " << key;
            applied = false;
        }
    };

    set_property("ro.product.device", props->stock_name);
    set_property("ro.product.name", props->stock_name);
    set_property("ro.product.model", props->model);

    for (const char* partition : {"system", "system_ext", "product", "vendor", "odm",
                                 "system_dlkm", "vendor_dlkm", "odm_dlkm"}) {
        const std::string prefix = std::string("ro.product.") + partition + ".";
        if (android::base::GetProperty(prefix + "device", "").empty()) {
            continue;
        }

        set_property(prefix + "device", props->stock_name);
        set_property(prefix + "name", props->stock_name);
        set_property(prefix + "model", props->model);
    }

    set_property("ro.build.fingerprint", props->fingerprint);
    for (const char* partition : {"vendor", "odm", "product", "system_ext", "system_dlkm",
                                 "vendor_dlkm", "odm_dlkm"}) {
        const std::string key = std::string("ro.") + partition + ".build.fingerprint";
        if (!android::base::GetProperty(key, "").empty()) {
            set_property(key, props->fingerprint);
        }
    }
    if (!system_fingerprint.empty()) {
        if (system_fingerprint.size() < PROP_VALUE_MAX) {
            set_property("ro.system.build.fingerprint", system_fingerprint);
        } else {
            // This property is loaded from the platform build.prop and can only be
            // updated in place, which rejects values of PROP_VALUE_MAX or longer.
            // Leave the platform value rather than reporting a partial failure.
            LOG(INFO) << "Leaving ro.system.build.fingerprint at platform value; variant value is "
                      << system_fingerprint.size() << " bytes";
        }
    } else {
        LOG(ERROR) << "Failed to derive variant system fingerprint";
        applied = false;
    }
    set_property("ro.build.description", props->description);
    set_property("ro.build.flavor", flavor);
    set_property("ro.lineage.device", props->device);
    set_property("vendor.boot.project_name", props->project);
    set_property("bluetooth.device.default_name", props->display_name);
    set_property("vendor.usb.product_string", props->display_name);
    set_property("ro.product.marketname", props->display_name);
    set_property("ro.build.expect.modem", props->modem);
    set_property("ro.build.expect.firmware", props->firmware);

    return applied;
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

    const bool variant_set = property_override("ro.vendor.oneplus.variant", name);
    const bool applied = ApplyVariantProperties(variant);
    const std::string status = !variant_set ? std::string("variant_failed:") + name
                                            : (applied ? "ok" : std::string("partial:") + name);
    property_override("ro.vendor.oneplus.variant_status", status.c_str());
    if (!variant_set) {
#ifdef ONEPLUS_VARIANT_NONFATAL
        LOG(ERROR) << "Failed to set OnePlus variant " << name << ": " << status;
        return;
#else
        LOG(FATAL) << "Failed to set OnePlus variant " << name << ": " << status;
#endif
    }
    if (!applied) {
        LOG(ERROR) << "Failed to apply OnePlus variant properties " << name << ": " << status;
    }
}
