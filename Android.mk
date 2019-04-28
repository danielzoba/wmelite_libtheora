LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := theora

LOCAL_SHARED_LIBRARIES := ogg vorbisidec

LOCAL_CFLAGS += \
-DTHEORA_EXPORTS -Wno-shift-negative-value 	-D_ANDROID -D_LIB \
-DAPP_UNIFIED_HEADERS -fstack-protector -fstrict-aliasing \
-fomit-frame-pointer -fintegrated-as -no-canonical-prefixes \
-Wall -Wno-parentheses -Wno-overloaded-virtual -Wstrict-overflow=0

LOCAL_C_INCLUDES += \
		$(LOCAL_PATH)/include/             \
		$(LOCAL_PATH)/lib/                 \
		$(LOCAL_PATH)/lib/arm_llvm_android \
		$(LOCAL_PATH)/../libogg/include    \
		$(LOCAL_PATH)/../libvorbisidec

		
LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/lib/collect.c \
        $(LOCAL_PATH)/lib/fdct.c \
        $(LOCAL_PATH)/lib/huffenc.c \
        $(LOCAL_PATH)/lib/mathops.c \
        $(LOCAL_PATH)/lib/rate.c \
        $(LOCAL_PATH)/lib/tokenize.c \
        $(LOCAL_PATH)/lib/apiwrapper.c \
        $(LOCAL_PATH)/lib/bitpack.c \
        $(LOCAL_PATH)/lib/decapiwrapper.c \
        $(LOCAL_PATH)/lib/decinfo.c \
        $(LOCAL_PATH)/lib/decode.c \
        $(LOCAL_PATH)/lib/dequant.c \
        $(LOCAL_PATH)/lib/encoder_disabled.c \
        $(LOCAL_PATH)/lib/fragment.c \
        $(LOCAL_PATH)/lib/huffdec.c \
        $(LOCAL_PATH)/lib/idct.c \
        $(LOCAL_PATH)/lib/info.c \
        $(LOCAL_PATH)/lib/internal.c \
        $(LOCAL_PATH)/lib/quant.c \
        $(LOCAL_PATH)/lib/state.c

ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)

LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/lib/arm_android_studio/armcpu.c \
        $(LOCAL_PATH)/lib/arm_android_studio/armstate.c \
        $(LOCAL_PATH)/lib/arm_android_studio/armbits.asm \
        $(LOCAL_PATH)/lib/arm_android_studio/armfrag.asm \
        $(LOCAL_PATH)/lib/arm_android_studio/armidct.asm \
        $(LOCAL_PATH)/lib/arm_android_studio/armloop.asm

LOCAL_CFLAGS += -D_ARM -DOC_ARM_ASM -DOC_ARM_ASM_EDSP=1 -DOC_ARM_ASM_MEDIA=1 -DOC_ARM_ASM_NEON=1 -DOC_ARM_CAN_UNALIGN=1 -DOC_ARM_CAN_UNALIGN_LDRD=0 -mfpu=neon    
        
endif

ifeq ($(TARGET_ARCH_ABI),x86)

LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/lib/x86/mmxfdct.c \
        $(LOCAL_PATH)/lib/x86/mmxfrag.c \
        $(LOCAL_PATH)/lib/x86/mmxidct.c \
        $(LOCAL_PATH)/lib/x86/mmxstate.c \
        $(LOCAL_PATH)/lib/x86/sse2fdct.c \
        $(LOCAL_PATH)/lib/x86/sse2idct.c \
        $(LOCAL_PATH)/lib/x86/x86cpu.c \
        $(LOCAL_PATH)/lib/x86/x86state.c

LOCAL_CFLAGS += -D_X86 -DOC_X86_ASM

endif

ifeq ($(TARGET_ARCH_ABI),x86_64)

LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/lib/x86/mmxfdct.c \
        $(LOCAL_PATH)/lib/x86/mmxfrag.c \
        $(LOCAL_PATH)/lib/x86/mmxidct.c \
        $(LOCAL_PATH)/lib/x86/mmxstate.c \
        $(LOCAL_PATH)/lib/x86/sse2fdct.c \
        $(LOCAL_PATH)/lib/x86/sse2idct.c \
        $(LOCAL_PATH)/lib/x86/x86cpu.c \
        $(LOCAL_PATH)/lib/x86/x86state.c

LOCAL_CFLAGS += -D_X86 -DOC_X86_ASM

endif




include $(BUILD_SHARED_LIBRARY)
