# Peta Modul X678B (vendor_dlkm + vendor_boot ramdisk)

Total modul unik: **376** (vendor_dlkm 200 + vendor_boot ramdisk 209, 33 overlap).

| Kategori | Jumlah | Arti |
|---|---|---|
| A | 360 | source/target ada di tree 6.12; bisa di-compile ulang |
| B | 7 | source ada tapi nama/target beda atau belum ada target bazel; perlu adaptasi ringan |
| C | 8 | tidak ada source di tree; butuh graft/port dari 5.10 |

Kategori A yang sudah masuk daftar `mgk_64.bzl`: **300** dari 360. Sisanya ada source tapi perlu ditambahkan ke daftar modul/overlay.

## Kategori B (perlu adaptasi nama/target)

- `bt_drv_connac1x.ko` (dlkm) -> vendor/mediatek/kernel_modules/connectivity/bt/linux_v2/chip/btmtk_chip_connac3.c
- `fair.ko` (dlkm) -> kernel_device_modules-6.12/drivers/misc/transsion/tran_sched/fair.c (belum ada target bazel)
- `mtk-lpm-dbg-common-v1.ko` (dlkm) -> kernel_device_modules-6.12/drivers/misc/mediatek/lpm/modules/debug/BUILD.bazel
- `mtk-lpm-dbg-mt6789.ko` (dlkm) -> kernel_device_modules-6.12/drivers/misc/mediatek/lpm/modules/debug/v6858/BUILD.bazel
- `mtk-swpm-dbg-v6789.ko` (dlkm) -> kernel_device_modules-6.12/drivers/misc/mediatek/lpm/modules/debug/v6858/BUILD.bazel
- `mtk_mm_heap.ko` (ramdisk) -> kernel_device_modules-6.12/drivers/misc/mediatek/trusted_mem (nama beda)
- `trans_sched.ko` (dlkm) -> kernel_device_modules-6.12/drivers/misc/transsion/tran_sched (belum ada target bazel)

## Kategori C (butuh graft/port 5.10)

- `ft3681_common.ko` (dlkm) -> tidak ada source; X678B pakai FocalTech FT3519 (focaltech/ft3519)
- `hl7138.ko` (ramdisk) -> tidak ada source di tree; Richtek HL7138 perlu port dari 5.10
- `look_around.ko` (dlkm) -> tidak ada source (modul Transsion)
- `mtk_tran_hvdcp20.ko` (ramdisk) -> source ada `drivers/power/supply/mtk_tran_hvdcp20_driver.c`, belum ada target bazel
- `mtk_tran_tc30.ko` (ramdisk) -> source ada `drivers/power/supply/mtk_tran_tc30_driver.c`, belum ada target bazel
- `wireless_mt5728.ko` (ramdisk) -> tidak ada source
- `wireless_ta.ko` (ramdisk) -> tidak ada source

## Kategori A — daftar lengkap

| Modul | Sumber | Lokasi |
|---|---|---|
| `8250_mtk.ko` | ramdisk | 8250_mtk |
| `adapter_class.ko` | ramdisk | adapter_class |
| `adsp.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/adsp |
| `aee_aed.ko` | ramdisk | kernel_device_modules-6.12/drivers/misc/mediatek/aee/aed |
| `aee_hangdet.ko` | ramdisk | kernel_device_modules-6.12/drivers/misc/mediatek/aee/hangdet |
| `aee_rs.ko` | ramdisk | aee_rs |
| `archcounter_timesync.ko` | dlkm | archcounter_timesync |
| `arm_dsu_pmu.ko` | ramdisk | arm-dsu-pmu |
| `asix.ko` | dlkm | asix |
| `atf_logger.ko` | dlkm | atf_logger |
| `audio_ipi.ko` | dlkm | audio_ipi |
| `aw862xx_haptic.ko` | dlkm | kernel_device_modules-6.12/drivers/input/misc/aw862xx_haptic |
| `ax88179_178a.ko` | dlkm | ax88179_178a |
| `backlight_cooling.ko` | dlkm | backlight_cooling |
| `blocktag.ko` | ramdisk | blocktag |
| `board_temp.ko` | dlkm | board_temp |
| `bootprof.ko` | ramdisk | bootprof |
| `btif_drv.ko` | dlkm | btif_drv |
| `c2k_usb.ko` | dlkm | c2k_usb |
| `c2k_usb_f_via_atc.ko` | dlkm | c2k_usb_f_via_atc |
| `c2k_usb_f_via_ets.ko` | dlkm | c2k_usb_f_via_ets |
| `c2k_usb_f_via_gps.ko` | dlkm | c2k_usb_f_via_gps |
| `c2k_usb_f_via_modem.ko` | dlkm | c2k_usb_f_via_modem |
| `c2k_usb_f_via_pcv.ko` | dlkm | c2k_usb_f_via_pcv |
| `cam_qos.ko` | dlkm | cam_qos |
| `camera_dip_isp6s.ko` | dlkm | camera_dip_isp6s |
| `camera_eeprom.ko` | dlkm | camera_eeprom |
| `camera_fdvt_isp51.ko` | dlkm | camera_fdvt_isp51 |
| `camera_isp.ko` | dlkm | camera_isp |
| `camera_mem.ko` | dlkm | camera_mem |
| `camera_rsc_isp60.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/cameraisp/rsc/BUILD.bazel |
| `ccci_auxadc.ko` | dlkm | ccci_auxadc |
| `ccci_ccif.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/eccci |
| `ccci_dpmaif.ko` | dlkm | ccci_dpmaif |
| `ccci_fsm_scp.ko` | dlkm | ccci_fsm_scp |
| `ccci_md_all.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/eccci |
| `ccci_md_clk.ko` | dlkm | ccci_md_clk |
| `ccci_rtc.ko` | dlkm | ccci_rtc |
| `ccci_util_lib.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/ccci_util |
| `ccmni.ko` | dlkm | ccmni |
| `cfg80211.ko` | ramdisk | cfg80211 |
| `charger_class.ko` | ramdisk | charger_class |
| `charger_cooling.ko` | dlkm | charger_cooling |
| `clk-bringup.ko` | ramdisk | clk-bringup |
| `clk-chk-mt6789.ko` | ramdisk | kernel_device_modules-6.12/drivers/clk/mediatek/clkmgr_ko.bzl → clkchk-mt6789.c |
| `clk-common.ko` | ramdisk | clk-common |
| `clk-dbg-mt6789.ko` | dlkm | kernel_device_modules-6.12/drivers/clk/mediatek/clkdbg-mt6789.c |
| `clk-disable-unused.ko` | dlkm | clk-disable-unused |
| `clk-fmeter-mt6789.ko` | ramdisk | kernel_device_modules-6.12/drivers/clk/mediatek/clk-fmeter-mt6789.c |
| `clk-mt6789.ko` | ramdisk | clk |
| `clk-mt6789-audiosys.ko` | ramdisk | clk-mt6789-audiosys |
| `clk-mt6789-bus.ko` | ramdisk | clk-mt6789-bus |
| `clk-mt6789-cam.ko` | ramdisk | clk-mt6789-cam |
| `clk-mt6789-disp_dsc.ko` | ramdisk | clk-mt6789-disp_dsc |
| `clk-mt6789-i2c.ko` | ramdisk | clk-mt6789-i2c |
| `clk-mt6789-img.ko` | ramdisk | clk-mt6789-img |
| `clk-mt6789-impen.ko` | ramdisk | clk-mt6789-impen |
| `clk-mt6789-mfgcfg.ko` | ramdisk | clk-mt6789-mfgcfg |
| `clk-mt6789-mmsys.ko` | ramdisk | clk-mt6789-mmsys |
| `clk-mt6789-vcodec.ko` | ramdisk | clk-mt6789-vcodec |
| `clkbuf.ko` | ramdisk | clkbuf |
| `cmdq-platform-mt6789.ko` | ramdisk | cmdq-platform-mt6789 |
| `cmdq-sec-drv.ko` | dlkm | cmdq-sec-drv |
| `cmdq-test.ko` | dlkm | cmdq-test |
| `cmdq_helper_inf.ko` | ramdisk | cmdq_helper_inf |
| `connadp.ko` | dlkm | connadp |
| `connfem.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/connfem |
| `cpudvfs.ko` | dlkm | cpudvfs |
| `cpufreq_sugov_ext.ko` | dlkm | cpufreq_sugov_ext |
| `cpuqos_v3.ko` | dlkm | cpuqos_v3 |
| `cqhci.ko` | ramdisk | cqhci |
| `dbgtop-drm.ko` | ramdisk | dbgtop-drm |
| `defrag_gc_ko.ko` | dlkm | defrag_gc_ko |
| `dev_gc.ko` | dlkm | dev_gc |
| `device-apc-common.ko` | ramdisk | device-apc-common |
| `device-apc-mt6789.ko` | ramdisk | device-apc-mt6789 |
| `devmpu.ko` | dlkm | devmpu |
| `emi.ko` | ramdisk | emi |
| `emi-mpu.ko` | ramdisk | emi-mpu |
| `extcon-mtk-usb.ko` | ramdisk | extcon-mtk-usb |
| `extdev_io_class.ko` | ramdisk | extdev_io_class |
| `fhctl.ko` | dlkm | fhctl |
| `flashlight.ko` | dlkm | flashlight |
| `flashlights-ocp81375.ko` | dlkm | flashlights-ocp81375 |
| `fmradio_drv_mt6631_6635.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/fmradio/BUILD.bazel |
| `fpsgo.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/performance/fpsgo_v3 |
| `ged.ko` | dlkm | ged |
| `gps_drv_stp.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/gps |
| `gps_pwr.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/gps |
| `gpueb.ko` | dlkm | gpueb |
| `gt9886.ko` | dlkm | gt9886 |
| `gt9896s.ko` | dlkm | gt9896s |
| `gz_ipc_mod.ko` | dlkm | gz_ipc_mod |
| `gz_irq_mod.ko` | dlkm | gz_irq_mod |
| `gz_log_mod.ko` | dlkm | gz_log_mod |
| `gz_main_mod.ko` | dlkm | gz_main_mod |
| `gz_trusty_mod.ko` | dlkm | gz_trusty_mod |
| `gz_tz_system.ko` | dlkm | gz_tz_system |
| `gz_virtio_mod.ko` | dlkm | gz_virtio_mod |
| `hf_manager.ko` | dlkm | hf_manager |
| `i2c-mt65xx.ko` | ramdisk | i2c-mt65xx |
| `imgsensor_isp6s.ko` | dlkm | imgsensor_isp6s |
| `industrialio-triggered-buffer.ko` | ramdisk | industrialio-triggered-buffer |
| `iommu_debug.ko` | ramdisk | iommu-debug |
| `iommu_gz.ko` | dlkm | iommu_gz |
| `iommu_secure.ko` | ramdisk | iommu-secure |
| `iommu_test.ko` | ramdisk | iommu_test |
| `irq-dbg.ko` | ramdisk | irq-dbg |
| `isee.ko` | ramdisk | isee |
| `kfifo_buf.ko` | ramdisk | kfifo_buf |
| `leds-mtk.ko` | ramdisk | leds-mtk |
| `leds-mtk-disp.ko` | ramdisk | leds-mtk-disp |
| `leds-mtk-pwm.ko` | ramdisk | leds-mtk-pwm |
| `load_track.ko` | dlkm | load_track |
| `log_store.ko` | ramdisk | log_store |
| `lzo.ko` | dlkm | lib/lzo (GKI CONFIG_LZO_COMPRESS=y) |
| `lzo-rle.ko` | dlkm | lib/lzo (GKI CONFIG_LZO_COMPRESS=y) |
| `mac80211.ko` | ramdisk | mac80211 |
| `main2af.ko` | dlkm | main2af |
| `main3af.ko` | dlkm | main3af |
| `mainaf.ko` | dlkm | mainaf |
| `mali_kbase_mt6789.ko` | dlkm | vendor/mediatek/kernel_modules/gpu/gpu_mali/mali_avalon/a16w_jm/drivers/gpu/arm/midgard/BUILD.bazel |
| `mali_mgm_mt6789.ko` | dlkm | vendor/mediatek/kernel_modules/gpu (platform mt6789) |
| `mali_prot_alloc_mt6789.ko` | dlkm | vendor/mediatek/kernel_modules/gpu |
| `mcDrvModule.ko` | ramdisk | mcdrvmodule |
| `mcupm.ko` | dlkm | mcupm |
| `md_cooling_all.ko` | dlkm | md_cooling_all |
| `mddp.ko` | dlkm | mddp |
| `mdp_drv_mt6789.ko` | dlkm | kernel_device_modules-6.12/drivers/gpu/drm/mediatek/dpc/dpc_v2/BUILD.bazel |
| `mediatek-cpufreq-hw.ko` | ramdisk | mediatek-cpufreq-hw |
| `mediatek-drm.ko` | ramdisk | mediatek-drm |
| `mediatek-drm-gateic.ko` | ramdisk | kernel_device_modules-6.12/drivers/gpu/drm/panel/mtk_drm_gateic.c |
| `met.ko` | dlkm | vendor/mediatek/kernel_modules/met_drv_v3/BUILD.bazel |
| `met_backlight_api.ko` | dlkm | met_backlight_api |
| `met_emi_api.ko` | dlkm | met_emi_api |
| `met_gpu_adv_api.ko` | dlkm | met_gpu_adv_api |
| `met_gpu_api.ko` | dlkm | met_gpu_api |
| `met_ipi_api.ko` | dlkm | met_ipi_api |
| `met_mcupm_api.ko` | dlkm | met_mcupm_api |
| `met_scmi_api.ko` | dlkm | met_scmi_api |
| `met_sspm_api.ko` | dlkm | met_sspm_api |
| `met_vcore_api.ko` | dlkm | met_vcore_api |
| `mkp.ko` | ramdisk | mkp |
| `mmprofile.ko` | ramdisk | mmprofile |
| `mmqos-common.ko` | ramdisk | mmqos-common |
| `mmqos-mt6789.ko` | ramdisk | mmqos-mt6789 |
| `monitor_hang.ko` | ramdisk | monitor_hang |
| `mrdump.ko` | ramdisk | mrdump |
| `mt6358-accdet.ko` | dlkm | mt6358-accdet |
| `mt6358-regulator.ko` | ramdisk | mt6358-regulator |
| `mt6358_battery.ko` | ramdisk | kernel_device_modules-6.12/drivers/power/supply/BUILD.bazel (LEGACY_GAUGE_MODULES) |
| `mt635x-auxadc.ko` | ramdisk | mt635x-auxadc |
| `mt6375.ko` | ramdisk | mt6375 |
| `mt6375-adc.ko` | ramdisk | mt6375-adc |
| `mt6375-auxadc.ko` | ramdisk | mt6375-auxadc |
| `mt6397.ko` | ramdisk | mt6397 |
| `mt63xx-debug.ko` | ramdisk | mt63xx-debug |
| `mt63xx-oc-debug.ko` | dlkm | mt63xx-oc-debug |
| `mt6577_auxadc.ko` | ramdisk | mt6577_auxadc |
| `mt6789-mt6366.ko` | dlkm | mt6789-mt6366 |
| `mt6789_dcm.ko` | ramdisk | kernel_device_modules-6.12/drivers/misc/mediatek/dcm/mt6789_dcm_autogen.c |
| `mtk-afe-external.ko` | dlkm | mtk-afe-external |
| `mtk-btcvsd.ko` | dlkm | mtk-btcvsd |
| `mtk-cmdq-drv-ext.ko` | ramdisk | mtk-cmdq-drv-ext |
| `mtk-cqdma.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/cqdma |
| `mtk-dvfsrc.ko` | ramdisk | mtk-dvfsrc |
| `mtk-dvfsrc-devfreq.ko` | ramdisk | mtk-dvfsrc-devfreq |
| `mtk-dvfsrc-helper.ko` | ramdisk | mtk-dvfsrc-helper |
| `mtk-dvfsrc-regulator.ko` | ramdisk | mtk-dvfsrc-regulator |
| `mtk-dvfsrc-start.ko` | dlkm | mtk-dvfsrc-start |
| `mtk-emi.ko` | ramdisk | mtk-emi |
| `mtk-icc-core.ko` | ramdisk | mtk-icc-core |
| `mtk-kpd.ko` | ramdisk | mtk-kpd |
| `mtk-lpm.ko` | dlkm | mtk-lpm |
| `mtk-lpm-plat-v1.ko` | dlkm | mtk-lpm-plat-v1 |
| `mtk-mbox.ko` | dlkm | mtk-mbox |
| `mtk-mbox-mailbox.ko` | ramdisk | mtk-mbox-mailbox |
| `mtk-mmc.ko` | ramdisk | mtk-mmc |
| `mtk-mmc-autok.ko` | ramdisk | mtk-mmc-autok |
| `mtk-mmc-dbg.ko` | ramdisk | mtk-mmc-dbg |
| `mtk-mmdvfs.ko` | ramdisk | mtk-mmdvfs |
| `mtk-mmdvfs-debug.ko` | ramdisk | mtk-mmdvfs-debug |
| `mtk-mml.ko` | ramdisk | mtk-mml |
| `mtk-pm-domain-disable-unused.ko` | dlkm | mtk-pm-domain-disable-unused |
| `mtk-pmic-keys.ko` | ramdisk | mtk-pmic-keys |
| `mtk-pmic-wrap.ko` | ramdisk | mtk-pmic-wrap |
| `mtk-pwm.ko` | dlkm | mtk-pwm |
| `mtk-scp-audio.ko` | dlkm | mtk-scp-audio |
| `mtk-scp-audiocommon.ko` | dlkm | mtk-scp-audiocommon |
| `mtk-scp-ultra.ko` | dlkm | mtk-scp-ultra |
| `mtk-scp-vow.ko` | dlkm | mtk-scp-vow |
| `mtk-scpsys.ko` | ramdisk | mtk-scpsys |
| `mtk-scpsys-bringup.ko` | ramdisk | mtk-scpsys-bringup |
| `mtk-scpsys-mt6789.ko` | ramdisk | mtk-scpsys-mt6789 |
| `mtk-smi.ko` | ramdisk | mtk-smi |
| `mtk-smi-dbg.ko` | ramdisk | mtk-smi-dbg |
| `mtk-socinfo.ko` | ramdisk | mtk-socinfo |
| `mtk-sp-spk-amp.ko` | dlkm | mtk-sp-spk-amp |
| `mtk-spmi-pmic.ko` | ramdisk | mtk-spmi-pmic |
| `mtk-ssc.ko` | dlkm | mtk-ssc |
| `mtk-ssc-dbg-v2.ko` | dlkm | mtk-ssc-dbg-v2 |
| `mtk-swpm.ko` | dlkm | mtk-swpm |
| `mtk-swpm-dbg-common-v1.ko` | dlkm | mtk-swpm-dbg-common-v1 |
| `mtk-swpm-perf-arm-pmu.ko` | ramdisk | mtk-swpm-perf-arm-pmu |
| `mtk-uart-apdma.ko` | ramdisk | mtk-uart-apdma |
| `mtk-vcodec-common.ko` | dlkm | mtk-vcodec-common |
| `mtk-vcodec-dec-v1.ko` | dlkm | kernel_device_modules-6.12/drivers/media/platform/mtk-vcodec/BUILD.bazel |
| `mtk-vcodec-enc-v1.ko` | dlkm | kernel_device_modules-6.12/drivers/media/platform/mtk-vcodec/BUILD.bazel |
| `mtk-vcu.ko` | dlkm | mtk-vcu |
| `mtk-vow.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/scp |
| `mtk_battery_oc_throttling.ko` | dlkm | mtk_battery_oc_throttling |
| `mtk_bp_thl.ko` | dlkm | mtk_bp_thl |
| `mtk_charger_algorithm_class.ko` | ramdisk | mtk_charger_algorithm_class |
| `mtk_charger_framework.ko` | ramdisk | mtk_charger_framework |
| `mtk_chg_det.ko` | ramdisk | mtk_chg_det |
| `mtk_chg_type_det.ko` | ramdisk | mtk_chg_type_det |
| `mtk_cm_ipi.ko` | dlkm | mtk-cm-ipi |
| `mtk_cm_mgr.ko` | dlkm | mtk-cm-mgr |
| `mtk_cm_mgr_mt6789.ko` | dlkm | mtk-cm-mgr-mt6789 |
| `mtk_core_ctl.ko` | dlkm | mtk-core-ctl |
| `mtk_cpu_power_throttling.ko` | dlkm | mtk-cpu-power-throttling |
| `mtk_dcm.ko` | ramdisk | mtk_dcm |
| `mtk_disp_notify.ko` | ramdisk | mtk_disp_notify |
| `mtk_disp_sec.ko` | dlkm | mtk_disp_sec |
| `mtk_dramc.ko` | ramdisk | mtk-dramc |
| `mtk_dynamic_loading_throttling.ko` | dlkm | mtk_dynamic_loading_throttling |
| `mtk_fpsgo.ko` | dlkm | kernel_device_modules-6.12/drivers/misc/mediatek/performance/fpsgo_v3 |
| `mtk_gpu_hal.ko` | dlkm | mtk_gpu_hal |
| `mtk_gpu_qos.ko` | dlkm | mtk_gpu_qos |
| `mtk_gpufreq_mt6789.ko` | dlkm | kernel_device_modules-6.12/drivers/gpu/mediatek/gpufreq/v2_legacy/BUILD.bazel |
| `mtk_gpufreq_wrapper.ko` | dlkm | mtk_gpufreq_wrapper |
| `mtk_heap_debug.ko` | dlkm | mtk_heap_debug |
| `mtk_iommu.ko` | ramdisk | mtk-iommu |
| `mtk_irtx_pwm.ko` | dlkm | mtk_irtx_pwm |
| `mtk_jpeg.ko` | dlkm | kernel_device_modules-6.12/drivers/media/platform/mtk-jpeg |
| `mtk_low_battery_throttling.ko` | dlkm | mtk_low_battery_throttling |
| `mtk_md_power_throttling.ko` | dlkm | mtk-md-power-throttling |
| `mtk_mdpm.ko` | dlkm | mtk-mdpm |
| `mtk_panel_ext.ko` | ramdisk | mtk_panel_ext |
| `mtk_pbm.ko` | dlkm | mtk-pbm |
| `mtk_pd_adapter.ko` | ramdisk | mtk_pd_adapter |
| `mtk_pd_charging.ko` | ramdisk | mtk_pd_charging |
| `mtk_pep.ko` | ramdisk | mtk_pep |
| `mtk_pep20.ko` | ramdisk | mtk_pep20 |
| `mtk_pep40.ko` | ramdisk | mtk_pep40 |
| `mtk_pep50.ko` | ramdisk | mtk_pep50 |
| `mtk_perf_common.ko` | dlkm | mtk-perf-common |
| `mtk_perf_ioctl.ko` | dlkm | mtk_perf_ioctl |
| `mtk_printk_ctrl.ko` | ramdisk | mtk_printk_ctrl |
| `mtk_qos.ko` | dlkm | mtk_qos |
| `mtk_rpmsg_mbox.ko` | dlkm | mtk_rpmsg_mbox |
| `mtk_sec_heap.ko` | dlkm | mtk_sec_heap |
| `mtk_slbc.ko` | ramdisk | mtk-slbc |
| `mtk_sync.ko` | ramdisk | mtk_sync |
| `mtk_tinysys_ipi.ko` | dlkm | mtk_tinysys_ipi |
| `mtk_u_ether.ko` | dlkm | mtk_u_ether |
| `mtk_usb_f_rndis.ko` | dlkm | mtk-usb-f-rndis |
| `mtk_wdt.ko` | ramdisk | mtk_wdt |
| `musb_boost.ko` | ramdisk | musb_boost |
| `musb_hdrc.ko` | ramdisk | musb_hdrc |
| `musb_main.ko` | ramdisk | musb_main |
| `nt37703_fhdp_dsi_vdo_tm_panda_120hz_x678b.ko` | ramdisk | kernel_device_modules-6.12/drivers/gpu/drm/panel/BUILD.bazel (Tahap 1) |
| `nvmem-mt635x-efuse.ko` | dlkm | kernel_device_modules-6.12/drivers/nvmem |
| `nvmem_mtk-devinfo.ko` | ramdisk | nvmem_mtk-devinfo |
| `pca_rfc_ta.ko` | ramdisk | pca_rfc_ta |
| `pd-chk-mt6789.ko` | ramdisk | kernel_device_modules-6.12/drivers/clk/mediatek/mtk-pd-chk-mt6789.c |
| `pd_dbg_info.ko` | ramdisk | pd-dbg-info |
| `phy-generic.ko` | ramdisk | phy-generic |
| `phy-mtk-tphy.ko` | ramdisk | phy-mtk-tphy |
| `phy-mtk-ufs.ko` | ramdisk | phy-mtk-ufs |
| `pidmap.ko` | ramdisk | pidmap |
| `pinctrl-mt6789.ko` | ramdisk | pinctrl |
| `pinctrl-mtk-common-v2_debug.ko` | ramdisk | pinctrl-mtk-common-v2_debug |
| `pinctrl-mtk-v2.ko` | ramdisk | kernel_device_modules-6.12/drivers/pinctrl/mediatek |
| `pmic_lbat_service.ko` | ramdisk | pmic-lbat-service |
| `pmic_temp.ko` | dlkm | pmic_temp |
| `pmsr.ko` | dlkm | pmsr |
| `pnpmgr.ko` | dlkm | pnpmgr |
| `prop_ta_class.ko` | ramdisk | prop_ta_class |
| `pwm-mtk-disp.ko` | ramdisk | pwm-mtk-disp |
| `read_ahead.ko` | dlkm | read_ahead |
| `reboot-mode.ko` | dlkm | reboot-mode |
| `regmap-spmi.ko` | ramdisk | regmap-spmi |
| `regulator-vibrator.ko` | ramdisk | regulator-vibrator |
| `reset-ti-syscon.ko` | ramdisk | reset-ti-syscon |
| `rfc_ta.ko` | ramdisk | rfc_ta |
| `richtek_spm_cls.ko` | dlkm | richtek_spm_cls |
| `rpmb.ko` | ramdisk | rpmb |
| `rpmb-mtk.ko` | ramdisk | rpmb-mtk |
| `rps_perf.ko` | dlkm | rps_perf |
| `rt-regmap.ko` | ramdisk | rt-regmap |
| `rt4831a_drv.ko` | ramdisk | rt4831a_drv |
| `rt5133-regulator.ko` | ramdisk | rt5133-regulator |
| `rt9471.ko` | ramdisk | rt9471 |
| `rt_pd_manager.ko` | ramdisk | rt_pd_manager |
| `rtc-mt6397.ko` | ramdisk | rtc-mt6397 |
| `scheduler.ko` | dlkm | scheduler |
| `scp.ko` | dlkm | scp |
| `sd_tray.ko` | ramdisk | sd_tray |
| `sec.ko` | ramdisk | sec |
| `sec-rng.ko` | ramdisk | sec-rng |
| `sensorhub.ko` | dlkm | kernel_device_modules-6.12/drivers/sensorhub |
| `shrink_slabd.ko` | dlkm | shrink_slabd |
| `snd-soc-audiodsp-common.ko` | dlkm | snd-soc-audiodsp-common |
| `snd-soc-fs1599.ko` | dlkm | snd-soc-fs1599 |
| `snd-soc-mt6366.ko` | dlkm | snd-soc-mt6366 |
| `snd-soc-mt6789-afe.ko` | dlkm | snd-soc-mt6789-afe |
| `snd-soc-mtk-common.ko` | dlkm | snd-soc-mtk-common |
| `snd-soc-mtk-scp-ultra.ko` | dlkm | snd-soc-mtk-scp-ultra |
| `snd-soc-rt5512.ko` | dlkm | snd-soc-rt5512 |
| `snd-soc-tfa98xx.ko` | dlkm | snd-soc-tfa98xx |
| `soc_temp_lvts.ko` | dlkm | soc_temp_lvts |
| `spi-mt65xx.ko` | ramdisk | spi-mt65xx |
| `spmi-mtk-pmif.ko` | ramdisk | spmi-mtk-pmif |
| `spmtwam.ko` | dlkm | spmtwam |
| `sspm_v3.ko` | dlkm | sspm_v3 |
| `sub2af.ko` | dlkm | sub2af |
| `subaf.ko` | dlkm | subaf |
| `syscon-reboot-mode.ko` | dlkm | syscon-reboot-mode |
| `system_heap.ko` | ramdisk | system_heap |
| `task_turbo.ko` | dlkm | task_turbo |
| `tcpc_class.ko` | ramdisk | tcpc-class |
| `tcpc_rt1711h.ko` | ramdisk | tcpc-rt1711h |
| `tcpci_late_sync.ko` | ramdisk | tcpci_late_sync |
| `teeperf.ko` | ramdisk | teeperf |
| `thermal-generic-adc.ko` | dlkm | thermal-generic-adc |
| `thermal_interface.ko` | dlkm | thermal_interface |
| `thermal_trace.ko` | dlkm | thermal_trace |
| `tinysys-scmi.ko` | ramdisk | tinysys-scmi |
| `tkv.ko` | ramdisk | tkv |
| `tkv_recovery.ko` | ramdisk | tkv_recovery |
| `tnek.ko` | dlkm | tnek |
| `trace_mmstat.ko` | dlkm | trace_mmstat |
| `tran_auto_test.ko` | ramdisk | tran_auto_test |
| `tran_battery_aging.ko` | ramdisk | tran_battery_aging |
| `tran_chg.ko` | ramdisk | tran_chg |
| `tran_common_class.ko` | ramdisk | tran_common_class |
| `tran_expand_key.ko` | ramdisk | tran_expand_key |
| `tran_fp.ko` | ramdisk | kernel_device_modules-6.12/drivers/input/fingerprint/tran_common_v2/BUILD.bazel |
| `tran_fre.ko` | dlkm | tran_fre |
| `tran_otg.ko` | ramdisk | tran_otg |
| `tran_perf_util.ko` | dlkm | tran_perf_util |
| `tran_rhi.ko` | ramdisk | tran_rhi |
| `trancam_driver_elapsedtime.ko` | dlkm | trancam_driver_elapsedtime |
| `transsion_resmonitor.ko` | dlkm | transsion_resmonitor |
| `transsion_tranlog.ko` | dlkm | transsion_tranlog |
| `trusted_mem.ko` | dlkm | trusted_mem |
| `ufs-mediatek-dbg.ko` | ramdisk | ufs-mediatek-dbg |
| `ufs-mediatek-mod.ko` | ramdisk | kernel_device_modules-6.12/drivers/ufs |
| `uload_ind.ko` | dlkm | uload_ind |
| `usb_switch.ko` | ramdisk | usb_switch |
| `vcp.ko` | dlkm | vcp |
| `vcp_status.ko` | ramdisk | vcp_status |
| `vdec-fmt.ko` | dlkm | vdec-fmt |
| `widevine_driver.ko` | dlkm | widevine_driver |
| `wlan_drv_gen4m_6789.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/wlan/core/gen4m |
| `wmt_chrdev_wifi.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity |
| `wmt_drv.ko` | dlkm | vendor/mediatek/kernel_modules/connectivity/wlan/core/gen4m |
| `zram.ko` | dlkm | drivers/block/zram/zram_drv.c (GKI CONFIG_ZRAM=y) |
| `zsmalloc.ko` | dlkm | mm/zsmalloc.c (GKI CONFIG_ZSMALLOC=y) |

- `meta.ko`: source 6.12 ada di `drivers/misc/mediatek/usb/usb_meta` (target `usb_meta`), nama modul stock `meta`.
- `nfc_i2c.ko`: source 6.12 ada di `drivers/nfc/pn544/i2c.c` (upstream `pn544`), belum ada target bazel di `drivers/nfc`.

## Catatan khusus

- `nt37703_fhdp_dsi_vdo_tm_panda_120hz_x678b.ko` (stock ramdisk) digantikan driver 6.12 baru: `panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b.ko` di `drivers/gpu/drm/panel`.
- `ft3681_common.ko` (FocalTech FT3681) tidak ada source; X678B pakai FT3519 -> `focaltech_ts_ft3519.ko` dari `drivers/input/touchscreen/focaltech/ft3519`.
- `rt9471.ko` ada source 6.12 (`drivers/power/supply/rt9471.c`), belum masuk daftar modul X678B di `mgk_64.bzl` (baru ditambahkan untuk x6833b).
- `gt9886.ko`/`gt9896s.ko` ada source tapi Goodix tidak dipasang di X678B -> dikeluarkan dari load list.
- `mali_kbase_mt6789.ko` source ada di `vendor/mediatek/kernel_modules/gpu/gpu_mali/mali_avalon/a16w_jm` dengan platform `mt6789` (target `mali_kbase_mt6789_a16w_jm`).
- `trans_sched.ko`/`fair.ko`: source Transsion ada di `drivers/misc/transsion/tran_sched/` (fair.c) tapi belum ada BUILD.bazel.
