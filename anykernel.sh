### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string=Lunaris Kernel for Xiaomi 11T Pro (vili)
do.devicecheck=1
do.modules=1
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=vili
device.name2=custom_vili
device.name3=lineage_vili
device.name4=lahaina
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install
split_boot;
flash_boot;
flash_generic dtbo;
## end boot install


## init_boot files attributes
#init_boot_attributes() {
#set_perm_recursive 0 0 755 644 $RAMDISK/*;
#set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
#} # end attributes

# init_boot shell variables
#BLOCK=init_boot;
#IS_SLOT_DEVICE=1;
#RAMDISK_COMPRESSION=auto;
#PATCH_VBMETA_FLAG=auto;

# reset for init_boot patching
#reset_ak;

# init_boot install
#dump_boot; # unpack ramdisk since it is the new first stage init ramdisk where overlay.d must go

#write_boot;
## end init_boot install


## vendor_kernel_boot shell variables
#BLOCK=vendor_kernel_boot;
#IS_SLOT_DEVICE=1;
#RAMDISK_COMPRESSION=auto;
#PATCH_VBMETA_FLAG=auto;

# reset for vendor_kernel_boot patching
#reset_ak;

# vendor_kernel_boot install
#split_boot; # skip unpack/repack ramdisk, e.g. for dtb on devices with hdr v4 and vendor_kernel_boot

#flash_boot;
## end vendor_kernel_boot install


## vendor_boot files attributes
#vendor_boot_attributes() {
#set_perm_recursive 0 0 755 644 $RAMDISK/*;
#set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
#} # end attributes

# vendor_boot shell variables
BLOCK=vendor_boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# reset for vendor_boot patching
reset_ak;

# vendor_boot install
dump_boot;
patch_cmdline "block2mtd.block2mtd=" "block2mtd.block2mtd=/dev/block/sda15,2097152";
patch_cmdline "mtdoops.mtddev=" "mtdoops.mtddev=0";
patch_cmdline "mtdoops.record_size=" "mtdoops.record_size=2097152";
patch_cmdline "mtdoops.dump_oops=" "mtdoops.dump_oops=1";
patch_cmdline "log_buf_len=" "log_buf_len=2M";
patch_cmdline "ignore_loglevel" "ignore_loglevel";
patch_cmdline "oops=" "oops=panic";
patch_cmdline "panic=" "panic=5";
patch_cmdline "softlockup_panic=" "softlockup_panic=1";
patch_cmdline "hung_task_panic=" "hung_task_panic=1";
if [ -d "$AKHOME/vendor_ramdisk/lib/modules" ] && [ -d "$RAMDISK/lib/modules" ]; then
  cp -af "$AKHOME/vendor_ramdisk/lib/modules/"*.ko "$RAMDISK/lib/modules/";
  chmod 644 "$RAMDISK/lib/modules/"*.ko;
  chown 0:0 "$RAMDISK/lib/modules/"*.ko;
fi;
repack_ramdisk;
flash_boot;
## end vendor_boot install

