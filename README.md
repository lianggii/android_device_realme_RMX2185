Realme C11/C12/C15 Device Tree - RMX2185/RMX2189/RMX2180
================================================================


Basic   | Spec Sheet
-------:|:-------------------------
CPU     | Octa-core (4x2.3 GHz Cortex-A53 & 4x1.8 GHz Cortex-A53)
Chipset | MediaTek Helio G35 (12 nm)
GPU     | PowerVR GE8320
Memory  | 2/3/4 GB
Shipped Android Version | Android 10, realme UI 1.0, Upgradable Android 11, Realme UI2
Storage | 32/64 GB (eMMC type)
MicroSD | Up to 512 GB 
Battery | Li-Po 5000 mAh (RMX2185)/ 6000 mAh (RMX2180 & RMX2185), non-removable
Dimensions | 164.5 x 75.9 x 9.8 mm (6.48 x 2.99 x 0.39 in)
Display | 720 x 1560 pixels, 6.50" IPS LCD, 19.5:9 ratio (~264 ppi density)
Rear Camera 1 | 13 MP, f/2.2, (wide), PDAF
Rear Camera 2 | 2 MP B/W, f/2.4
Rear Camera 3 | 2 MP, f/2.4
Front Camera | 5 MP, f/2.0, (wide)
Release Month | 2020, June 30 (RMX2185), 2020, August 14 (RMX2189), 2020, July 28 (RMX2180) 

![Realme C12](https://fdn2.gsmarena.com/vv/pics/realme/realme-c12-2.jpg "Realme C12")

Copyright (C) 2023 Arrow OS. Device tree originally by picasso09, forked and
forward-ported to LineageOS 22.2 by lianggii.

LineageOS 22.2 (Android 15) Port Notes
-------------------------------------

This tree is a forward-port of the LineageOS 21 (Android 14) tree to
LineageOS 22.2 (Android 15) on branch `lineage-22.2`. It is still a work in
progress and has not produced a booting native build yet.

Fork layout (github.com/lianggii):
- `android_device_realme_RMX2185` (this repo), branch `lineage-22.2`
- `android_vendor_realme_RMX2185`, branch `lineage-22.2` (RUI2 blobs migrated
  to Soong prebuilt modules for A15)
- Kernel is still taken from `picasso09/android_kernel_RMX2185` (branch
  `c05-clang18`); the BPF fix in `kernel/bpf/arraymap.c` has not been pushed
  to a fork yet.

Key A15 changes:
- Product inherits `vendor/lineage/config/common_full_phone.mk`.
- `vendor/realme/RMX2185-ims` is optional (`inherit-product-if-exists`); the
  upstream IMS repo is currently unavailable (404).
- Power HAL uses `android.hardware.power-service.lineage-libperfmgr` with
  `configs/powerhint.json` and `device/lineage/sepolicy/libperfmgr`.
- Removed A15-removed modules: `product_charger_res_images_vendor`,
  `libprotobuf-cpp-full-3.9.1-vendorcompat`.
- Vibrator soong config is set explicitly for `mediatek_vibrator`.
- Kernel clang path uses `$(BUILD_TOP)`; GCC 4.9 binutils comes from the
  LineageOS 22.2 manifest snippet.

See `PORTING_A15.md` in the workspace root for build instructions, missing
blobs (IMS), and known follow-ups.

Build notes:
- Sync with `repo init -u https://github.com/LineageOS/android.git -b lineage-22.2`
  then copy `.repo/local_manifests/lineage-22.xml` and pass `--local-manifest`.
- Lunch target: `lineage_RMX2185-userdebug`.
- `SELINUX_IGNORE_NEVERALLOWS` is still in use, so build `userdebug`/`eng` only.
