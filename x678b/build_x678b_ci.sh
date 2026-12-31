#!/usr/bin/env bash
# x678b/build_x678b_ci.sh -- build the X678B (MT6789) 6.12 DDK modules on a Linux host
# or GitHub Actions. Uses the same pinned MediaTek Kleaf workspace as rs4/build-modules.sh.
#
#   x678b/build_x678b_ci.sh [--ws KLEAF_WS] [--mws MODULE_WS] [--jobs N] [--only TARGET...]
#
# Examples:
#   x678b/build_x678b_ci.sh --only panel-nt37703 focaltech_ts_ft3519 rt9471
#   x678b/build_x678b_ci.sh
set -eo pipefail
set -x
SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
KWS=""; MWS=""; JOBS="$(nproc 2>/dev/null || echo 4)"; ONLY=()
while [[ $# -gt 0 ]]; do
    case "$1" in
        --ws) KWS="$2"; shift 2 ;;
        --mws) MWS="$2"; shift 2 ;;
        --jobs) JOBS="$2"; shift 2 ;;
        --only) shift; while [[ $# -gt 0 && $1 != --* ]]; do ONLY+=("$1"); shift; done ;;
        -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
        *) echo "unknown argument: $1" >&2; exit 2 ;;
    esac
done

die() { echo "ERROR: $*" >&2; exit 1; }
[[ -n "$KWS" && -n "$MWS" ]] || die "usage: --ws <kleaf workspace> --mws <module workspace> (see rs4/fetch-workspace.sh / rs4/setup-modules-ws.sh)"
[[ -d "$KWS/prebuilts" && -d "$KWS/external" ]] || die "$KWS has no prebuilts/external"
[[ -x "$MWS/kernel/tools/bazel" && -f "$MWS/kernel/out/rs4/KERNEL_OBJ/build.config" ]] || \
    die "$MWS/kernel is not a prepared module workspace (run rs4/setup-modules-ws.sh first)"

cd "$MWS/kernel"
export DEVICE_MODULES_DIR="kernel_device_modules-6.12"
export BUILD_CONFIG="out/rs4/KERNEL_OBJ/build.config"
export OUT_DIR="out/x678b/KLEAF_OBJ" DIST_DIR="out/x678b/KLEAF_OBJ/dist"
export DEFCONFIG_OVERLAYS="entry_level.config x678b_mt6789_overlay.config"
export PROJECT="mgk_64_k612" ARCH="arm64" MODE="ack"
export SANDBOX_ARGS="--allow_yanked_versions=all --check_direct_dependencies=off --keep_going"
mkdir -p "$OUT_DIR"
set +e
set -x
source "${DEVICE_MODULES_DIR}/kernel/kleaf/_setup_env.sh"
set -e
export KERNEL_VERSION=common-6.12
build_scope=internal; [[ -d "vendor/mediatek/tests/kernel" ]] || build_scope=customer
KLEAF_OUT=("--output_root=${OUT_DIR}" "--output_base=${OUT_DIR}/bazel/output_user_root/output_base")
KLEAF_ARGS=(${DEBUG_ARGS:-} ${SANDBOX_ARGS} --config=stamp --repo_manifest="${ROOT_DIR}/${DEVICE_MODULES_DIR}/fake_manifest.xml"
  --experimental_writable_outputs --allow_ddk_unsafe_headers=1 --workaround_btrfs_b292212788
  "--//build/bazel_mgk_rules:kernel_version=${KERNEL_VERSION_NUM}" --experimental_optimize_ddk_config_actions
  "--user_ddk_unsafe_headers=//${DEVICE_MODULES_DIR}:mtk_use_gki_unsafe_headers" "--jobs=${JOBS}")

# define_mgk_ddk_ko expands targets to {name}.{project}.{version}.{build}.
SFX="${PROJECT}.${KERNEL_VERSION_NUM}.${MODE}"
# Default: the three X678B board modules plus the transsion core set.
DEFAULT_TARGETS=(
  "//${DEVICE_MODULES_DIR}/drivers/gpu/drm/panel:panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b.${SFX}"
  "//${DEVICE_MODULES_DIR}/drivers/input/touchscreen/focaltech/ft3519:focaltech_ts_ft3519.${SFX}"
  "//${DEVICE_MODULES_DIR}/drivers/power/supply:rt9471.${SFX}"
)
targets=()
if [[ ${#ONLY[@]} -eq 0 ]]; then
  targets=("${DEFAULT_TARGETS[@]}")
else
  for t in "${ONLY[@]}"; do
    case "$t" in
      panel-nt37703|panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b)
        targets+=("//${DEVICE_MODULES_DIR}/drivers/gpu/drm/panel:panel-nt37703-fhdp-dsi-vdo-tm-panda-x678b.${SFX}") ;;
      focaltech_ts_ft3519|ft3519)
        targets+=("//${DEVICE_MODULES_DIR}/drivers/input/touchscreen/focaltech/ft3519:focaltech_ts_ft3519.${SFX}") ;;
      rt9471)
        targets+=("//${DEVICE_MODULES_DIR}/drivers/power/supply:rt9471.${SFX}") ;;
      /*) targets+=("$t") ;;
      *) die "unknown target: $t" ;;
    esac
  done
fi

echo "START $(date -u +%FT%TZ) common-6.12 -> $(readlink -f common-6.12)"
echo "Targets: ${targets[*]}"
tools/bazel "${KLEAF_OUT[@]}" build "${KLEAF_ARGS[@]}" --//build/kernel/kleaf:kmi_symbol_list_violations_check=true "${targets[@]}"
echo "DONE $(date -u +%FT%TZ)"
echo "Outputs under ${OUT_DIR}/bazel/output_user_root/output_base/execroot"
