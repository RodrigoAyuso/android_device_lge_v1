# Copyright (C) 2016 The Android Open Source Project
#               2017 The LineageOS Project
#                    TeamHacklG
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# inherit from the proprietary things
include device/lge/msm7x27a-common/BoardConfigCommon.mk

# Kernel
BOARD_KERNEL_CMDLINE := androidboot.hardware=v1 androidboot.selinux=permissive
# Minimal recovery kernel
TARGET_KERNEL_CONFIG := twrp_v1_defconfig

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 12582912
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 12582912
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 958398464
BOARD_USERDATAIMAGE_PARTITION_SIZE := 1876951040

# Recovery FSTAB
TARGET_RECOVERY_FSTAB := device/lge/v1/rootdir/root/fstab.v1

# BT Include
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := device/lge/v1/bluetooth

# TWRP: theme, storage and image size settings
include device/lge/msm7x27a-common/recovery/twrp.mk

# Unified Device
TARGET_UNIFIED_DEVICE := true
TARGET_OTA_ASSERT_DEVICE := E410,E411,E415,E420,v1

# Native model/firmware identity; keep the OTA codename stable.
TARGET_INIT_VENDOR_LIB := libinit_v1

# Audio
