##### Project #####

PROJECT			?= AT32F405
BUILD_DIR		 = Build

# Programmer, jlink
FLASH_PROGRM	?= jlink

##### Toolchains #######

ARM_TOOLCHAIN	?= /Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/bin

# path to JLinkExe
JLINKEXE		?= /Applications/SEGGER/JLink/JLinkExe 
JLINK_DEVICE	?= AT32F405RCT7
JLINK_EXT_DEVICE?= AT32F405_256

##### Paths ############

# Link descript file for this chip
LDSCRIPT		= Libraries/cmsis/cm4/device_support/startup/gcc/linker/AT32F405xC_FLASH.ld
# Library build flags
LIB_FLAGS		= USE_STDPERIPH_DRIVER AT32F405RCT7

# C source folders
CDIRS	:= User/src \
		Libraries/cmsis/cm4/device_support \
		Libraries/drivers/src 
		
# C source files (if there are any single ones)
CFILES := 

# ASM source folders
ADIRS	:= User/src
# ASM single files
AFILES	:= Libraries/cmsis/cm4/device_support/startup/gcc/startup_at32f402_405.s

# Include paths
INCLUDES	:= User/inc \
			Libraries/cmsis/cm4/core_support \
			Libraries/cmsis/cm4/device_support \
			Libraries/drivers/inc 

include ./rules.mk
