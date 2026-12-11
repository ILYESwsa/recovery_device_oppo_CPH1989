# AERA Recovery tree: OPPO Reno2 F (CPH1989, MT6771), branch `aera-16.0-v5`

Translated from the OPPO F11 (CPH1911) tree at
[aera-16.0-v5](https://github.com/ILYESwsa/pbrp_device_oppo_f11/tree/aera-16.0-v5)
(commit `9512338` — its last three CI/aera-gpu commits intentionally not carried
over). The two devices share the MT6771 platform; this tree keeps the CPH1989
codename, kernel/dtb/dtbo prebuilts, build fingerprint and the Reno2 F UI
hardware values (backlight 531/1023); everything else follows the F11 AERA
layout.

What the F11 aera-16.0-v5 tree brought (inherited here):

- AERA (Android 16) build configuration: all `AERA_*` flags live in
  `BoardConfig.mk` (selene-style), short `recovery.fstab` with the remaining
  raw partitions in `twrp.flags`, `system.prop` with `ro.hardware` and the
  explicit A-only / system-as-root markers.
- Decryption: Trustonic TEE stack (mobicore + OPPO cryptoeng + keymaster 3.0 +
  gatekeeper HAL) wired through keystore2's km_compat, fscrypt v1 policies,
  `PRODUCT_SHIPPING_API_LEVEL := 28` (Android 9 launch level, matching the
  stock ROM's v1 filename padding).
- Ramdisk budget: `AERA_USE_EXTREME_COMPRESSION`, bash dropped
  (`AERA_REMOVE_BASH`), the 4 MB Goodix fingerprint TA and the health@2.1 HAL
  dropped, legacy battery sysfs path.
- `aera_dbglog.sh` bootloop logger to `/cache`, tolerant-bindmount vold patch
  (`patches/`), CI (`.github/workflows/build.yml`).

Untested on hardware — treat the first images as bring-up builds.

Build (fresh shell, `AERA_BUILD_DEVICE` set before envsetup):

```bash
repo init -u https://github.com/AERA-Recovery/android_manifest.git -b aera-16.0 --depth=1
repo sync -c -j8 --force-sync --no-clone-bundle --no-tags
git clone -b aera-16.0-v5 https://github.com/ILYESwsa/recovery_device_oppo_CPH1989 device/oppo/CPH1989
export AERA_BUILD_DEVICE=CPH1989
source build/envsetup.sh
lunch twrp_CPH1989-bp2a-eng
mka adbd recoveryimage
```

## Credits

- Omar (real-omar) — CPH1989 android-12.1 tree and its original bring-up
- Kareem Ebrahem [@mrx7014](https://github.com/mrx7014)
- SeifHecker2099 [@SeifHossam17](https://github.com/SeifHossam17)
- Seif Hamoud [@X0EG0](https://github.com/X0EG0)
- ILYESwsa — aera-16.0 translation (F11 tree)
- AERA Recovery team, OrangeFox Team, TWRP team
