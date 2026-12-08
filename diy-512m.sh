#!/bin/bash
# 512MB RAM 魔改版适配（hanwckf openwrt-21.02 源码）
# 内存节点在 base dtsi：reg = <0 0x40000000 0 0x10000000> -> 0x20000000
set -e

DTS="target/linux/mediatek/files-5.4/arch/arm64/boot/dts/mediatek/mt7981-360-t7-base.dtsi"
if [ ! -f "$DTS" ]; then
    echo "ERROR: $DTS not found"
    exit 1
fi

echo "Before:"
grep -A2 'memory {' "$DTS" | head -4

sed -i 's/0 0x40000000 0 0x10000000/0 0x40000000 0 0x20000000/g' "$DTS"

echo "After:"
grep -A2 'memory {' "$DTS" | head -4

grep -q "0 0x40000000 0 0x20000000" "$DTS" || { echo "ERROR: patch failed"; exit 1; }
echo "512MB patch OK"
