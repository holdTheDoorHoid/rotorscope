#!/usr/bin/env bash
# Check that an ESP32-S3 image's start-up code is whole: `Reset` must run on to set the vector
# table, call `__post_init` and enter `main`. It reads the ELF file only; no board is touched.
#
#   tools/check-s3-boot.sh <elf>...     e.g. firmware/node-wifi/target/xtensa-esp32s3-none-elf/release/node-wifi
#
# Why: rustc does not emit separate `global_asm!` items in source order. With xtensa-lx-rt 0.23.0
# that cut `Reset` in two. The image linked, and then ran off the end of the first half into the
# exception handler, so the board reset for ever without printing a line. A successful link
# therefore proves nothing here. See firmware/patches/README.md.
#
# Needs xtensa-esp32s3-elf-objdump on PATH (`. ~/export-esp.sh`).
# Exit 0: every image is whole. Exit 1: at least one is not, or could not be read.
set -euo pipefail
(( $# )) || { echo "usage: $0 <elf>..." >&2; exit 1; }
objdump=${OBJDUMP:-xtensa-esp32s3-elf-objdump}
command -v "$objdump" >/dev/null || { echo "FAIL $objdump is not on PATH: run '. ~/export-esp.sh' first" >&2; exit 1; }

fails=0
for elf in "$@"; do
  if ! asm=$("$objdump" -d -j .rwtext --disassemble=Reset "$elf" 2>/dev/null) || ! grep -q '<Reset>:' <<<"$asm"; then
    echo "FAIL $elf: no Reset function found (not an ESP32-S3 image?)" >&2; fails=$((fails + 1)); continue
  fi
  # Each must appear inside Reset, in this order.
  last=0 missing=
  for want in '<__pre_init>' 'wsr.vecbase' '<__post_init>' '<main>'; do
    line=$(grep -nF -- "$want" <<<"$asm" | head -1 | cut -d: -f1 || true)
    if [[ -z $line ]] || (( line <= last )); then missing=$want; break; fi
    last=$line
  done
  if [[ -n $missing ]]; then
    echo "FAIL $elf: Reset does not reach $missing: this image cannot boot" >&2; fails=$((fails + 1))
  else
    echo "ok   $elf: Reset reaches main"
  fi
done
exit $(( fails > 0 ))
