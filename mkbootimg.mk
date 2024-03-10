BOOT_SIGNER := $(HOST_OUT_EXECUTABLES)/boot_signer
BOOT_IMAGE_SIGNING_KEY := $(dir $(BOARD_CUSTOM_BOOTIMG_MK))verity
BOOT_IMAGE_SIGNING_DEPS := $(BOOT_SIGNER) $(BOOT_IMAGE_SIGNING_KEY).pk8 $(BOOT_IMAGE_SIGNING_KEY).x509.pem

recoveryimage-deps += $(BOOT_IMAGE_SIGNING_DEPS)

$(foreach b,$(INSTALLED_BOOTIMAGE_TARGET), $(eval $(call add-dependency,$(b),$(call bootimage-to-kernel,$(b)))))

# $1: boot image target
define build_boot_supports_boot_signer
  $(MKBOOTIMG) --kernel $(call bootimage-to-kernel,$(1)) $(INTERNAL_BOOTIMAGE_ARGS) $(INTERNAL_MKBOOTIMG_VERSION_ARGS) $(BOARD_MKBOOTIMG_ARGS) --output $(1)
  $(BOOT_SIGNER) /boot $(1) $(BOOT_IMAGE_SIGNING_KEY).pk8 $(BOOT_IMAGE_SIGNING_KEY).x509.pem $(1)
  $(call assert-max-image-size,$(1),$(call get-bootimage-partition-size,$(1),boot))
endef

$(INSTALLED_BOOTIMAGE_TARGET): $(MKBOOTIMG) $(INTERNAL_BOOTIMAGE_FILES) $(BOOT_IMAGE_SIGNING_DEPS)
	$(call pretty,"Target boot image: $@")
	$(call build_boot_supports_boot_signer,$@)

$(call declare-container-license-metadata,$(INSTALLED_BOOTIMAGE_TARGET),SPDX-license-identifier-GPL-2.0-only SPDX-license-identifier-Apache-2.0,restricted notice,$(BUILD_SYSTEM)/LINUX_KERNEL_COPYING build/soong/licenses/LICENSE,"Boot Image",boot)
$(call declare-container-license-deps,$(INSTALLED_BOOTIMAGE_TARGET),$(INTERNAL_BOOTIMAGE_FILES),$(PRODUCT_OUT)/:/)

UNMOUNTED_NOTICE_VENDOR_DEPS += $(INSTALLED_BOOTIMAGE_TARGET)

.PHONY: bootimage-nodeps
bootimage-nodeps: $(MKBOOTIMG) $(BOOT_IMAGE_SIGNING_DEPS)
	@echo "make $@: ignoring dependencies"
	$(foreach b,$(INSTALLED_BOOTIMAGE_TARGET),$(call build_boot_supports_boot_signer,$(b)))

# $(1): output file
define build-recoveryimage-target
  $(MKBOOTIMG) $(INTERNAL_RECOVERYIMAGE_ARGS) $(INTERNAL_MKBOOTIMG_VERSION_ARGS) $(BOARD_RECOVERY_MKBOOTIMG_ARGS) --output $(1)
  $(BOOT_SIGNER) /recovery $(1) $(BOOT_IMAGE_SIGNING_KEY).pk8 $(BOOT_IMAGE_SIGNING_KEY).x509.pem $(1)
  $(call assert-max-image-size,$(1),$(call get-hash-image-max-size,$(BOARD_RECOVERYIMAGE_PARTITION_SIZE)))
endef

$(INSTALLED_RECOVERYIMAGE_TARGET): $(recoveryimage-deps)
	$(call build-recoveryimage-target, $@)
