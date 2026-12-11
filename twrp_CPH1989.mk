#
# SPDX-License-Identifier: Apache-2.0
#
PRODUCT_RELEASE_NAME := CPH1989

# AERA product for OPPO Reno2 F. Lunch: twrp_CPH1989-bp2a-eng
# (the twrp_ product prefix is only the build-system name, like the AERA
# reference trees)

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Common recovery configuration
$(call inherit-product, vendor/twrp/config/common.mk)

$(call inherit-product, device/oppo/CPH1989/device.mk)

PRODUCT_DEVICE := CPH1989
PRODUCT_NAME := twrp_CPH1989
PRODUCT_BRAND := oppo
PRODUCT_MODEL := Reno 2F
PRODUCT_MANUFACTURER := oppo
PRODUCT_RELEASE_NAME := CPH1989

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="CPH1989-user 11 RP1A.200720.011 1670067820572 release-keys"

BUILD_FINGERPRINT := OPPO/CPH1989/CPH1989:11/RP1A.200720.011/1670067820572:user/release-keys

AERA_STATUS_ICONS_ALIGN := center
