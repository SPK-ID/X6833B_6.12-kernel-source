#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
out=$(realpath -m -- "${1:?usage: check-dt.sh OUTPUT_DIR}")
bsp=$root/kernel_device_modules-6.12
dts=$bsp/arch/arm64/boot/dts
mkdir -p "$out"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

compile() {
    "${DTS_CPP:-clang}" -E -P -nostdinc -undef -x assembler-with-cpp \
        -I "$dts" -I "$bsp/include" -I "$root/include" "$dts/mediatek/$1.dts" \
        -o "$tmp/$1.dts"
    dtc -q -q -@ -I dts -O dtb -o "$out/$2" "$tmp/$1.dts"
}
compile mt6789 mt6789.dtb
compile x678b_dtbo x678b.dtbo
fdtoverlay -i "$out/mt6789.dtb" -o "$out/mt6789-x678b-merged.dtb" "$out/x678b.dtbo"

merged=$out/mt6789-x678b-merged.dtb
[[ $(fdtget "$merged" / model-external-name) == 'Infinix X678B' ]]
dsi=$(fdtget "$merged" /__symbols__ dsi0)
panel=$(fdtget "$merged" "$dsi" compatible 2>/dev/null || true)
[[ $(fdtget "$merged" "$dsi/panel1@0" compatible) == 'nt37703,fhdp,dsi,vdo,tm,panda,x678b' ]]
i2c0=$(fdtget "$merged" /__symbols__ i2c0)
[[ $(fdtget "$merged" "$i2c0/focaltech@38" compatible) == 'focaltech,fts' ]]
[[ $(fdtget "$merged" "$i2c0/focaltech@38" status) == okay ]]
i2c5=$(fdtget "$merged" /__symbols__ i2c5)
[[ $(fdtget "$merged" "$i2c5/rt-swchg@53" compatible) == 'richtek,swchg' ]]
[[ $(fdtget "$merged" "$i2c5/rt-swchg@53" status) == okay ]]
touch=$(fdtget "$merged" /__symbols__ touch_panel)
[[ $(fdtget "$merged" "$touch" status) == disabled ]]
gauge=$(fdtget "$merged" /__symbols__ mtk_gauge)
[[ $(fdtget -t u "$merged" "$gauge" active-table) == 5 ]]
for p in $(fdtget -p "$merged" "$gauge"); do
    case "$p" in battery0-profile-t*) ;; esac
done
fdtget -t x "$merged" "$gauge" battery0-profile-t0 >/dev/null
odm=$(fdtget "$merged" /__symbols__ odm)
[[ $(fdtget "$merged" "$odm/led@6" compatible) == 'mediatek,lcd-backlight' ]]
sspm=$(fdtget "$merged" /__symbols__ sspm)
for key in sspm-res-ram sspm_res_ram; do
    sep=${key:4:1}
    [[ $(fdtget -tx "$merged" "$sspm" "${key}${sep}start") == 0 ]]
    [[ $(fdtget -tx "$merged" "$sspm" "${key}${sep}size") == 110000 ]]
done
echo "X678B device tree OK"
