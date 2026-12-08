#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device.mk
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Cromite webview on microG (WITH_GMS=true) builds; vendor/cromite decides, see its Android.mk
$(call inherit-product-if-exists, vendor/cromite/config.mk)

IS_PHONE := true

PRODUCT_NAME := lineage_pdx203
PRODUCT_DEVICE := pdx203
PRODUCT_MANUFACTURER := Sony
PRODUCT_BRAND := Sony
PRODUCT_MODEL := Xperia 1 II

PRODUCT_GMS_CLIENTID_BASE := android-sonymobile

TARGET_VENDOR_PRODUCT_NAME := pdx203

PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=XQ-AT52 \
    TARGET_PRODUCT=XQ-AT52 \
    PRIVATE_BUILD_DESC="Sony/pdx203/pdx2032 10 QKQ1.200108.002 1:user release-keys"
#    PRIVATE_BUILD_DESC="XQ-AT51-user 10 58.0.A.3.214 058000A003021402854466984 release-keys"

BUILD_FINGERPRINT := Sony/pdx203/pdx203:10/QKQ1.200108.002/1:user/release-keys
#BUILD_FINGERPRINT := Sony/XQ-AT51/XQ-AT51:10/58.0.A.3.214/058000A003021402854466984:user/release-keys
