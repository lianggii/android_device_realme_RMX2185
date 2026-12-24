echo 'Device Setup (LineageOS 22.2 / Android 15 port)'
# Device tree and vendor tree are forked under github.com/lianggii (branch lineage-22.2).
# The kernel is still pulled from picasso09 until the BPF fix (kernel/bpf/arraymap.c)
# is pushed to github.com/lianggii/android_kernel_RMX2185.
git clone --depth=1 https://github.com/lianggii/android_device_realme_RMX2185 -b lineage-22.2 device/realme/RMX2185
git clone --depth=1 https://github.com/lianggii/android_vendor_realme_RMX2185 -b lineage-22.2 vendor/realme/RMX2185
# IMS vendor repo picasso09/android_vendor_realme_RMX2185-ims is 404 (unavailable).
# device.mk uses inherit-product-if-exists; restore/extract RUI2 IMS blobs separately.
# git clone --depth=1 https://github.com/picasso09/android_vendor_realme_RMX2185-ims vendor/realme/RMX2185-ims
git clone --depth=1 https://github.com/picasso09/android_kernel_RMX2185 -b c05-clang18 kernel/realme/RMX2185
git clone --depth=1 https://github.com/picasso09/proton-clang prebuilts/clang/host/linux-x86/proton-clang
git clone --depth=1 https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr -b lineage-22.2 device/mediatek/sepolicy_vndr
git clone --depth=1 https://github.com/LineageOS/android_hardware_mediatek -b lineage-22.2 hardware/mediatek
echo 'Done go to cook'
