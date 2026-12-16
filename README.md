# SM-A226B (a22x) TWRP 12.1 device tree — GKI 5.10 edition

This is the AOSP/TWRP source-tree copy of the device tree.  See
`../../../README.md` for full documentation, verified firmware facts, and
build instructions.

Quick reminders:

- Kernel: new GKI 5.10 `prebuilt/Image.gz` (built from `gki/common`, ACK
  `android13-5.10-lts`) — not the stock 4.14 kernel.
- GKI vendor modules: `prebuilt/vendor_modules/` + generated
  `recovery/root/init.recovery.modules.rc`.
- Boot layout: legacy header v2, page 2048, no `vendor_boot`/`init_boot`.
- Stock base DTB table (`prebuilt/dtb.img`) and EUR DTBO (`prebuilt/dtbo.img`)
  are extracted read-only from `A226BXXSBDZC3` firmware.
- Do not flash until the GKI hardware vendor modules (display, touch, storage,
  USB, charging) are ported and staged; currently only Samsung notifier core
  modules are available.
