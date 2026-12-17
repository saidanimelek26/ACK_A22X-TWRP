# Prebuilt artifacts

Do not edit by hand.  Populate with:

```bash
cd /home/melek/A22X/twrp
bash prepare-twrp-prebuilts.sh
```

Expected files:

| File | Source |
|---|---|
| `Image.gz` | new GKI 5.10 kernel, gzip of `../gki/out/gki/arch/arm64/boot/Image` |
| `dtb.img` | stock boot.img DTB section (157,879-byte DTBO table wrapping the 157,815-byte stock base FDT), copied read-only from A226BXXSBDZC3 |
| `dtbo.img` | stock EUR DTBO table+entry (109,224 bytes, `custom1=0x20`), copied read-only from stock `dtbo.img` |
| `vendor_modules/*.ko`, `modules.load` | GKI vendor modules from `../gki/out/vendor-ramdisk/lib/modules/<release>/` |

`../gki/out/dtb/dtbo-eur.img` is byte-identical to `dtbo.img` (verified against
stock firmware).  The stock base FDT differs from the supplied vendor-source
compile only in CPU `clock-frequency` (stock values are preserved here).
