#!/usr/bin/env bash
# Builds the Fm1-D50 firmware package on Linux or WSL, without Roland data: dist/fm1-d50vVERSION.fwsc and the install page in dist/page/.
#   tools/dspfreaks/build.sh [VERSION]        (default 1.3)
# Needs git, curl, xz, make, Python 3 and Pillow with raqm (Debian, Ubuntu: apt install git curl xz-utils make python3-pil libfribidi0 libraqm0).
# WORK: where fm1-base, JieLi's toolchain and three files of the AC79 SDK go (default ../fm1-platform; downloaded once).
set -euo pipefail
version="${1:-1.3}"
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"; cd "$repo"
work="$(realpath -m "${WORK:-$repo/../fm1-platform}")"; base="$work/fm1-base"
python3 -c "from PIL import features; assert features.check('raqm'), 'Pillow without raqm'"
mkdir -p "$work" dist
[ -d "$base" ] || bash tools/ci/fetch_platform.sh "$base"
[ -d "$base/.toolchain/jieli" ] || (cd "$base" && bash tools/setup_toolchain.sh --only jieli)
sdk="$base/.toolchain/ac79-sdk/cpu/wl82/tools"
if [ ! -f "$sdk/cfg/eq_cfg_hw.bin" ]; then      # (three files of the SDK are enough; build.py checks their SHA-256)
  mkdir -p "$sdk/cfg"
  for f in uboot.boot cfg_tool.bin cfg/eq_cfg_hw.bin; do
    curl -fsSL --retry 3 -o "$sdk/$f" "https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK/raw/AC79NN_SDK_V1.2.1_2023-12-13/cpu/wl82/tools/$f"
  done
fi
python3 tools/ci/make_pcm_table.py roms/gen
if ls roms/out/*.fdat roms/out/*.fmd5 >/dev/null 2>&1; then echo "D-50 data in roms/out: the package would carry it"; exit 1; fi
JIELI_DOCKER=0 python3 "$base/tools/build.py" fm1base --no-ble --release "$version"
bash tools/dspfreaks/make_page.sh "$base" "fm1base/build/d50-$version.fwsc" "$version" dist/page
cp "fm1base/build/d50-$version.fwsc" "dist/fm1-d50v$version.fwsc"
echo "dist/fm1-d50v$version.fwsc"
