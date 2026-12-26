#!/bin/sh
# 480i and 480p from this game's raster, dot by dot.
set -e
cd "$(dirname "$0")"
for p in 0 1; do
  for vb in 0 1; do
    rm -rf obj_dir
    verilator --binary --timing -Wno-fatal -GPROG=$p -GVB_AT_HB=$vb --top-module tb_480 \
        tb_480.sv ../../analogizer_480.sv ../../rtl/analogizer_timing.sv >build.log 2>&1 || { cat build.log; exit 1; }
    ./obj_dir/Vtb_480
  done
done
rm -rf obj_dir build.log
