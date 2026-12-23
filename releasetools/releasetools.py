#
# Copyright (C) 2009 The Android Open Source Project
# Copyright (c) 2011, The Linux Foundation. All rights reserved.
# Copyright (C) 2017 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

import common
import datetime
import os
import re

UNIFIED_EXTRA_PATH = "OTA/android-info-extra.txt"
UNIFIED_KEYS = {
    "unified-product",
    "cheeseburger.version-modem",
    "cheeseburger.version-firmware",
    "dumpling.version-modem",
    "dumpling.version-firmware",
}
MODEM_TIMESTAMP_RE = re.compile(r"\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}")
FIRMWARE_VERSION_RE = re.compile(r"\d+(?:\.\d+)+")

def FullOTA_Assertions(info):
  if common.OPTIONS.two_step:
    raise common.ExternalError(
        "Two-step OTAs are unsupported to preserve separately flashed recovery.")
  AddVendorAssertion(info)

  if NeedsUnifiedHandling(info.input_zip):
    requirements = ReadUnifiedRequirements(info.input_zip)
    CheckUnifiedRadioFiles(info.input_zip)
    AddUnifiedModemAssertion(info, requirements)
    return

  firmware_files = [
    os.path.basename(item)
    for item in info.input_zip.namelist()
    if item.startswith("RADIO/")
  ]

  if not firmware_files:
    # Firmware files not present, assert
    AddModemAssertion(info)
    return

  # Firmware files present, copy to OTA zip
  CopyBlobs(info.input_zip, info.output_zip)
  # And flash if necessary
  AddFirmwareUpdate(info, firmware_files)
  return

def IncrementalOTA_Assertions(info):
  if common.OPTIONS.two_step:
    raise common.ExternalError(
        "Two-step OTAs are unsupported to preserve separately flashed recovery.")
  AddVendorAssertion(info)

  target_zip = info.target_zip
  if NeedsUnifiedHandling(target_zip):
    if not IsUnifiedTarget(info.source_zip):
      raise common.ExternalError(
          "Unified incremental updates require a unified source build; use a full OTA.")
    requirements = ReadUnifiedRequirements(target_zip)
    CheckUnifiedRadioFiles(target_zip)
    # The generated source/target fingerprint assertion has not been
    # validated against recovery for the unified product. Do not emit an
    # incremental script until that compatibility is established.
    raise common.ExternalError(
        "Unified incremental OTAs are not supported yet; use a full OTA.")

  AddModemAssertion(info, target_zip)
  return

def ReadZipText(zip_file, paths):
  for path in paths:
    try:
      return zip_file.read(path).decode("utf-8")
    except KeyError:
      continue
  return None

def ParseProperties(text):
  props = {}
  for line in text.splitlines():
    line = line.strip()
    if not line or line.startswith("#"):
      continue
    key, separator, value = line.partition("=")
    if separator:
      props[key.strip()] = value.strip()
  return props

def ReadUnifiedExtra(target_zip):
  try:
    return target_zip.read(UNIFIED_EXTRA_PATH).decode("utf-8")
  except KeyError:
    return None

def HasUnifiedMarker(target_zip):
  text = ReadUnifiedExtra(target_zip)
  if text is None:
    return False
  for line in text.splitlines():
    line = line.strip()
    if not line:
      continue
    key, separator, value = line.partition("=")
    if separator and key.strip() == "unified-product" and value.strip():
      return True
  return False

def IsUnifiedTarget(target_zip):
  system_text = ReadZipText(
      target_zip, ("SYSTEM/build.prop", "SYSTEM/etc/build.prop"))
  if system_text is None:
    return False
  system_props = ParseProperties(system_text)
  if system_props.get("ro.infinity.device") != "oneplus5":
    return False

  vendor_text = ReadZipText(
      target_zip, ("VENDOR/build.prop", "VENDOR/etc/build.prop"))
  if vendor_text is None:
    raise common.ExternalError(
        "Unified target is missing vendor build properties.")
  vendor_props = ParseProperties(vendor_text)
  if vendor_props.get("ro.vendor.oneplus.unified") != "true":
    raise common.ExternalError(
        "Unified target is missing ro.vendor.oneplus.unified=true.")
  return True

def NeedsUnifiedHandling(target_zip):
  marker = HasUnifiedMarker(target_zip)
  unified = IsUnifiedTarget(target_zip)
  if marker and not unified:
    raise common.ExternalError(
        "Unified firmware metadata found in a non-unified target.")
  return unified

def ReadUnifiedRequirements(target_zip):
  text = ReadUnifiedExtra(target_zip)
  if text is None:
    raise common.ExternalError(
        "Unified target is missing " + UNIFIED_EXTRA_PATH + ".")
  return ParseUnifiedRequirements(text)

def ParseUnifiedRequirements(text):
  values = {}
  for line in text.splitlines():
    line = line.strip()
    if not line:
      continue
    key, separator, value = line.partition("=")
    key = key.strip()
    value = value.strip()
    if (not separator or key not in UNIFIED_KEYS or key in values or
        not value or "*" in value):
      raise common.ExternalError("Invalid unified firmware record.")
    values[key] = value

  if set(values) != UNIFIED_KEYS:
    raise common.ExternalError("Incomplete unified firmware records.")
  if values["unified-product"] != "infinity_oneplus5":
    raise common.ExternalError("Unexpected unified product.")

  for variant in ("cheeseburger", "dumpling"):
    modem = values[variant + ".version-modem"]
    firmware = values[variant + ".version-firmware"]
    if not MODEM_TIMESTAMP_RE.fullmatch(modem):
      raise common.ExternalError("Invalid modem timestamp for " + variant + ".")
    try:
      datetime.datetime.strptime(modem, "%Y-%m-%d %H:%M:%S")
    except ValueError:
      raise common.ExternalError("Invalid modem timestamp for " + variant + ".")
    if not FIRMWARE_VERSION_RE.fullmatch(firmware):
      raise common.ExternalError("Invalid firmware version for " + variant + ".")
  return values

def CheckUnifiedRadioFiles(target_zip):
  files = [
      entry.filename
      for entry in target_zip.infolist()
      if entry.filename.startswith("RADIO/") and not entry.is_dir()
  ]
  if files:
    raise common.ExternalError(
        "Unexpected firmware images in unified assertion-only OTA.")

def AddUnifiedModemAssertion(info, requirements):
  cheeseburger_modem = requirements["cheeseburger.version-modem"]
  cheeseburger_firmware = requirements["cheeseburger.version-firmware"]
  dumpling_modem = requirements["dumpling.version-modem"]
  dumpling_firmware = requirements["dumpling.version-firmware"]

  cmd = (
      'ifelse(oneplus.device_variant() == "cheeseburger",\n'
      '  (\n'
      '    ui_print("Detected OnePlus 5 (cheeseburger)");\n'
      '    assert(oneplus.verify_modem("' + cheeseburger_modem + '") == "1" ||\n'
      '           abort("OnePlus 5 requires firmware ' + cheeseburger_firmware +
      ' or newer."))),\n'
      '  ifelse(oneplus.device_variant() == "dumpling",\n'
      '    (\n'
      '      ui_print("Detected OnePlus 5T (dumpling)");\n'
      '      assert(oneplus.verify_modem("' + dumpling_modem + '") == "1" ||\n'
      '             abort("OnePlus 5T requires firmware ' + dumpling_firmware +
      ' or newer."))),\n'
      '    abort("Unsupported OnePlus hardware.")));')
  info.script.AppendExtra(cmd)

def CopyBlobs(input_zip, output_zip):
  for info in input_zip.infolist():
    f = info.filename
    # Copy files in 'RADIO' to output zip 'firmware-update'
    if f.startswith("RADIO/") and (f.__len__() > len("RADIO/")):
      fn = f[6:]
      common.ZipWriteStr(output_zip, "firmware-update/" + fn, input_zip.read(f))

def AddVendorAssertion(info):
  cmd = 'assert(oneplus.file_exists("/dev/block/bootdevice/by-name/vendor") == "1" || \
    abort("Error: Vendor partition doesn\'t exist!"););'
  info.script.AppendExtra(cmd)
  return

def AddModemAssertion(info, target_zip=None):
  if target_zip is None:
    target_zip = info.input_zip
  android_info = target_zip.read("OTA/android-info.txt").decode('utf-8')
  m = re.search(r'require\s+version-modem\s*=\s*(.+)', android_info)
  f = re.search(r'require\s+version-firmware\s*=\s*(.+)', android_info)
  if m and f:
    version_modem = m.group(1).rstrip()
    version_firmware = f.group(1).rstrip()
    if ((len(version_modem) and '*' not in version_modem) and \
        (len(version_firmware) and '*' not in version_firmware)):
      cmd = 'assert(oneplus.verify_modem("' + version_modem + '") == "1" || \
        abort("Error: This package requires firmware version ' + version_firmware + \
        ' or newer. Please upgrade firmware and retry!"););'
      info.script.AppendExtra(cmd)
  return

def AddFirmwareUpdate(info, filemap):
  android_info = info.input_zip.read("OTA/android-info.txt").decode('utf-8')
  m = re.search(r'require\s+version-modem\s*=\s*(.+)', android_info)
  f = re.search(r'require\s+version-firmware\s*=\s*(.+)', android_info)
  if m and f:
    version_modem = m.group(1).rstrip()
    version_firmware = f.group(1).rstrip()
    if ((len(version_modem) and '*' not in version_modem) and \
        (len(version_firmware) and '*' not in version_firmware)):
      info.script.AppendExtra('ifelse(oneplus.verify_modem("' + version_modem + '") != "1",')
      info.script.AppendExtra('(')
      info.script.AppendExtra('  ui_print("Upgrading firmware to ' + version_firmware + '");')
      for file in filemap:
        partname = os.path.splitext(file)[0]
        info.script.AppendExtra('package_extract_file("firmware-update/' + file + '", "/dev/block/bootdevice/by-name/' + partname + '");')
      info.script.AppendExtra('),')
      info.script.AppendExtra('(')
      info.script.AppendExtra('  ui_print("Firmware is up-to-date");')
      info.script.AppendExtra(')')
      info.script.AppendExtra(');')
