export TARGET_DEVICE_ALT="moonstone,sunstone,gemstone"
export FOX_REPLACE_TOOLBOX_GETPROP=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_ZSTD_BINARY=1
export FOX_USE_DATE_BINARY=1
export FOX_USE_BASH_SHELL=1
export FOX_DELETE_AROMAFM=1
export FOX_REMOVE_AAPT=1
export FOX_USE_GREP_BINARY=1
export FOX_USE_BUSYBOX_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_USE_PATCHELF_BINARY=1
export FOX_USE_FSCK_EROFS_BINARY=1
export FOX_COMPRESS_EXECUTABLES=1

export FOX_VIRTUAL_AB_DEVICE=1
export OF_USE_GREEN_LED=0
export FOX_USE_NANO_EDITOR=1
export FOX_USE_DATA_RECOVERY_FOR_SETTINGS=0
export OF_MAINTAINER="MyTeam"
export FOX_MISCELLANEOUS_ROOT_DIRECTORY="/data/media"
export FOX_SETTINGS_ROOT_DIRECTORY="/data/media"
export FOX_VARIANT="unified"

_fox_twres_target="bootable/recovery/gui/libguitwrp_defaults.go"
_fox_twres_patch="device/xiaomi/stone/patches/libguitwrp_defaults_abs_out.patch"
if [ -f "$_fox_twres_target" ] && [ -f "$_fox_twres_patch" ]; then
    if ! grep -q "path.IsAbs(outDir)" "$_fox_twres_target"; then
        patch -p1 -N -d bootable/recovery < "$_fox_twres_patch"
    fi
fi
unset _fox_twres_target _fox_twres_patch
