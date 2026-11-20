# Native gen2 SKU identification for the Oreo init hook.
ifeq ($(TARGET_DEVICE),v1)
ifndef LGE_GEN2_LIBINIT_v1_INCLUDED
LGE_GEN2_LIBINIT_v1_INCLUDED := true
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE := libinit_v1
LOCAL_SRC_FILES := init_v1.cpp
LOCAL_C_INCLUDES := system/core/init device/lge/msm7x27a-common/init
LOCAL_STATIC_LIBRARIES := libbase
LOCAL_CLANG := true
include $(BUILD_STATIC_LIBRARY)
endif
endif
