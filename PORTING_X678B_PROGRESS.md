# PROGRES PORTING X678B (MT6789, kernel 6.12)

## 1. Kondisi proyek
- Repo: ~/kernel, branch: x6833b-oss-6.12
- Target board: X678B (Infinix, MT6789), porting stock X678B ke 6.12
- Core kernel Linux 6.12 / GKI TIDAK diubah (sesuai arahan senior)
- Stock X678B: ~/kernel/x678b/stock/ (boot.img, vendor_boot.img, dtbo.img, vendor_dlkm.img, vendor_dlkm.raw.img, vbmeta.img)
- Template: X6833B (x6833b/, arch/arm64/configs/x6833b_*.fragment, DTS, mgk_64.bzl)

## 2. Tahap 1 — SELESAI & TERVERIFIKASI

### Stock hasil unpack (JANGAN diubah/ditimpa)
- x678b/stock/vendor_dlkm_x/ — debugfs rdump vendor_dlkm.raw.img (204 .ko + modules.load/dep/alias)
- x678b/stock/dtbo_x/dtbo_0.dtb + dtbo_0.dts — DTBO big-endian (magic 0xd7b7ab1e, hdr 32B, 1 entry, 66748 B @ 64), dtc -f
- x678b/stock/vendor_boot_x/ — VNDRBOOT v4, page 4096, vendor_ramdisk.img (27872950 B) LZ4 → ramdisk.cpio → ramdisk_x/ (209 .ko, fstab.mt6789, modules.load)
- x678b/stock/vendor_boot_x/dtb_x/dtb_0.dtb + dtb_0.dts — DTB vendor (FDT magic 0xd7b7ab1e, 200953 B)

### DTS / konfigurasi X678B (baru)
- kernel_device_modules-6.12/arch/arm64/boot/dts/mediatek/x678b_dtbo.dts — model "Infinix X678B", mmc0 off, mmc1 cd, mt6358_vemc_reg, sspm, mobicore
- kernel_device_modules-6.12/arch/arm64/boot/dts/mediatek/x678b_peripherals.dtsi — panel nt37703 TM Panda (dsi0, avdd 54/dvdd 63/vci 64/reset 85, gate-ic 0x12df), touch FocalTech ft3519 (i2c0@38, reset 152, avdd 62, irq 9), charger rt9471 (i2c5@53), Goodix dimatikan, haptic, fingerprint, pinctrl, helper-value
- kernel_device_modules-6.12/arch/arm64/boot/dts/mediatek/x678b_gauge.dtsi — 62 properti gauge dari dtb_0.dtb (x6833b/gauge-source.py)
- arch/arm64/configs/x678b_ci.fragment
- arch/arm64/configs/x678b_kleaf.fragment

### Driver panel X678B (baru)
- kernel_device_modules-6.12/drivers/gpu/drm/panel/panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b.c
- kernel_device_modules-6.12/drivers/gpu/drm/panel/panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b.h
- Terdaftar di PANELS/BUILD.bazel, Makefile, Kconfig

### Verifikasi Tahap 1
- clang -E + dtc + fdtoverlay: mt6789.dtb + x678b.dtbo lolos; model "Infinix X678B", panel compatible, ft3519 okay, rt9471 okay, gauge active-table=5, touch_panel disabled
- Overlay X6833B masih merge bersih (X6833B tidak rusak)
- gauge-source.py --check: 62 properti cocok

## 3. Tahap 2 — PROGRES SAAT INI

### Pemetaan modul
- x678b/module_map.md — 376 modul unik (vendor_dlkm 200 + vendor_boot 209, 33 overlap)
  - A: 360 modul punya source/target di tree 6.12 (300 di antaranya sudah di mgk_64.bzl)
  - B: 7 modul butuh adaptasi nama/target (bt_drv_connac1x, fair, trans_sched, mtk-lpm-dbg-*, mtk_mm_heap)
  - C: 8 modul tanpa source (ft3681_common, hl7138, look_around, wireless_mt5728, wireless_ta, mtk_tran_hvdcp20/tc30 belum ada target)

### Load list 6.12
- x678b/vendor_dlkm.load.x678b — buang gt9886, gt9896s, ft3681_common; tambah focaltech_ts_ft3519, rt9471, panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b, tran_fp_v2
- x678b/vendor_dlkm.load.x678b.stock — salinan asli (referensi)
- x678b/vendor_ramdisk.load.x678b — salinan referensi stock ramdisk

### Build CI (siap, belum dijalankan)
- x678b/build_x678b_ci.sh
- .github/workflows/build-x678b.yml

## 4. Status komponen
- Panel nt37703 TM Panda: driver 6.12 dibuat, belum ter-compile
- Touch FocalTech ft3519: source 6.12 ada, belum ter-compile
- Charger rt9471: source 6.12 ada, belum ter-compile
- Goodix gt9886/gt9896s: source ada, dinonaktifkan (tidak dipakai X678B)
- Modul inti X678B: butuh compile ulang/adaptasi dari source 6.12

## 5. Aturan keras
- JANGAN menimpa/menghapus x678b/stock/ dan subfolder ekstraknya
- JANGAN merusak dukungan X6833B
- JANGAN ubah lisensi
- JANGAN jalankan find /
- JANGAN rakit/flash boot.img/dtbo.img/vendor_dlkm.img sebelum modul berhasil dibuild

## 6. Langkah berikutnya
1. Jalankan build modul di PC Linux/GitHub Actions: x678b/build_x678b_ci.sh
2. Selesaikan kategori B/C: port/graft hl7138, ft3681_common, look_around, wireless_mt5728, wireless_ta, tambahkan target bazel trans_sched/fair, mtk-lpm-dbg-*, bt_drv_connac1x
3. Rakit boot.img/dtbo.img/vendor_dlkm.img (belum dilakukan)
