# TWRP tree: OPPO Reno2 F (CPH1989, MT6771), branch `twrp-16.0`

Built against https://github.com/TWRP-Test/platform_manifest_twrp_aosp (branch `twrp-16.0`);
its `twrp-default.xml` already includes `remove-minimal.xml`, so nothing is added to `local_manifests`.
Lunch: `twrp_CPH1989-bp2a-eng`. Status: bring-up, untested on this device.

Ported from ILYESwsa/pbrp_device_oppo_f11 `twrp-16.0` (the CPH1911 tree), itself translated from
`aera-16.0-v5`. Same SoC; the differences are the codename, prebuilts and the panel brightness range.

- Device config uses TWRP variables (`TW_*`, `USB_MTP_DEVICE`, `TARGET_SCREEN_*`).
- No source patches: the tree builds against the unmodified manifest.
- `aera_dbglog` is not started at boot (it mounts /cache a second time and breaks Format Cache);
  start it by hand with `setprop ctl.start aera_dbglog`.
- The AERA Wi-Fi stack (`init.recovery.wifi.rc`) is kept in the tree but not imported.
