# TWRP device tree for Sharp AQUOS EVER (SH-02J)

Minimal TWRP 3.7.0_9 device configuration for the NTT docomo Sharp AQUOS EVER
SH-02J (`sh02j`, Qualcomm MSM8937, ARM32, non-A/B).

| Basic                   | Spec Sheet                                       |
| :---------------------- | :----------------------------------------------- |
| Chipset                 | Qualcomm MSM8937 Snapdragon 430                  |
| CPU                     | Octa-core Cortex-A53 (4 x 1.4 GHz + 4 x 1.1 GHz) |
| GPU                     | Adreno 505                                       |
| Memory                  | 2 GB                                             |
| Shipped Android version | 6.0.1 (upgradable to 8.0.0)                      |
| Storage                 | 16 GB                                            |
| MicroSD                 | Up to 256 GB                                     |
| Battery                 | 2700 mAh (non-removable)                         |
| Display                 | 720 x 1280 pixels, 5.0" IGZO LCD                 |

## Features

Working:

- Display and backlight control (`portrait_hdpi`, `RGBA_8888`)
- Root ADB over legacy `android_usb` FunctionFS
- Mounting `/system`, `/vendor`, `/firmware`, `/cache` and `/data`
- Automatic FDE decryption on stock Android 8.0 (default password) via `system-vold`, `qseecomd` and Keymaster 3.0
- Unencrypted `/data` (such as LineageOS 18.1 builds for this device)
- Clearing the `misc` BCB command and preserving `/tmp/recovery.log` on reboot to system (`/sbin/rebootsystem.sh`)

Not included or limited:

- MTP and USB mass storage are excluded (`TW_EXCLUDE_MTP`, `TW_NO_USB_STORAGE`)
- `Reboot -> Bootloader` is disabled (`TW_NO_REBOOT_BOOTLOADER`)
- English UI only; encrypted backups, `bash`, `nano`, `python`, NTFS-3G and repack tools are excluded
- Hardware eMMC write protection on this handset prevents direct TWRP flashing or restoring of protected partitions (`boot`, `system`, `vendor`, `recovery`)
- FDE with a user-set PIN/password, microSD (`/external_sd`) and flashable ZIP installs are untested

## Build

Requires a Linux build host with JDK 8, Repo and Python 3.

1. Initialize the minimal TWRP 8.1 manifest and add [local_manifest.xml](local_manifest.xml):

```bash
repo init -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-8.1 --depth=1
mkdir -p .repo/local_manifests
cp local_manifest.xml .repo/local_manifests/sh02j.xml
repo sync -c -j6
```

2. Apply the two required patches (`bootable/recovery` 32-bit linker path + Keymaster 3.0 service user/group, and `build/make` `PLATFORM_VERSION`):

```bash
device/sharp/sh02j/apply-patches.sh
```

3. Provide `device/sharp/sh02j/prebuilt/kernel` (`zImage-dtb`). Extract it from your stock SH-02J 03.00.08 `recovery` dump, or copy a kernel built from [android_kernel_sharp_msm8937](https://github.com/Nich87/android_kernel_sharp_msm8937):

```bash
python3 device/sharp/sh02j/extract-kernel.py /path/to/stock-recovery-p29.img
```

Optional: copy your host `~/.android/adbkey.pub` to `device/sharp/sh02j/prebuilt/adb_keys` to enable key-authenticated ADB (`ro.adb.secure=1`).

4. Build the recovery image:

```bash
source build/envsetup.sh
lunch omni_sh02j-eng
mka -j6 recoveryimage ALLOW_MISSING_DEPENDENCIES=true
```

## Tested revisions

- Manifest (`twrp-8.1`): `8a1ad61ddbe7c86ab666548e83937ad9116e4359`
- `bootable/recovery` (`android-9.0`): `90e5d9559065cfa8b2b9a5dbb1c5cb7a88f034fa`
- `build/make`: `9215350cf131ef1b89ae38d8571b08ce5fd9098f`
- Stock 03.00.08 recovery kernel (`zImage-dtb`) SHA-256: `a54cacf8e1b33e82d29d4d17c2091145ad4270df89f52040d3bacf19a59c3977`
