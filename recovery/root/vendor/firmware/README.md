# Touch panel firmware (to add with touch vendor modules)

The stock and GKI touch drivers load panel firmware from
`/vendor/firmware`.  The original A22x TWRP tree carried these binaries:

- `Himax_firmware_fw_jdi.bin`, `Himax_firmware_fw_txd.bin`
- `Himax_firmware_mp_jdi.bin`, `Himax_firmware_mp_txd.bin`
- `novatek_ts_fw.bin`, `novatek_ts_mp.bin`

They are **not** copied here yet because no touch vendor module has been
ported.  When porting the Himax/Novatek/Ilitek/FocalTech touch modules, copy
the matching firmware files from the stock `vendor` image or the original A22x
TWRP tree into this directory so TWRP can load them from `/vendor/firmware`.
