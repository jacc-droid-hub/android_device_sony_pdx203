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

# Inherit from sony edo-common
-include device/sony/edo-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/pdx206

# Display: 336 dpi, about the XZ2C's physical UI size at 360 (this 6.1" 2520x1080 panel is
# ~449 ppi, the XZ2C's ~483); XperiaParts also offers 320 and 360
TARGET_SCREEN_DENSITY := 336

BOARD_KERNEL_CMDLINE += buildproduct=pdx206
TARGET_KERNEL_CONFIG := pdx206_defconfig

BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --second_offset $(BOARD_KERNEL_SECOND_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

# Props
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop

# Inherit from the proprietary version
-include vendor/sony/pdx206/BoardConfigVendor.mk


# Recovery at the stock density bucket (stock 420 dpi; Android itself runs lower, which made
# recovery small)
TARGET_RECOVERY_DENSITY := xxhdpi
