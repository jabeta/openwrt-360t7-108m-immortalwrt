#!/bin/bash
# 修改默认 LAN IP 为 192.168.100.1
set -e

GEN="package/base-files/files/bin/config_generate"
if [ ! -f "$GEN" ]; then
    GEN="package/base-files/files/etc/uci-defaults/..//bin/config_generate"
fi
if [ ! -f "$GEN" ]; then
    echo "ERROR: config_generate not found"
    find . -name config_generate -maxdepth 6 2>/dev/null | head -5
    exit 1
fi

echo "Before:"
grep -n 'ipad=${ipaddr' "$GEN" | head -3

sed -i 's/192\.168\.1\.1/192.168.100.1/g' "$GEN"

echo "After:"
grep -n '192.168.100.1' "$GEN" | head -3
