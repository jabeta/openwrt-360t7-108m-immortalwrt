#!/bin/bash
# hanwckf openwrt-21.02 源码的 feeds 处理。
# 说明：该老源码树（内核 5.4 + 旧 LuCI）没有与新版 helloworld /
# luci-theme-vantage / luci-app-easymesh 兼容的包版本，强行添加会让编译失败。
# 因此这里只做标准 feeds 更新安装，不引入第三方 feed。
# 需要插件请在刷好后用 opkg 装，或使用方案②（官方 25.12，已带全套插件）。
set -e

./scripts/feeds update -a
./scripts/feeds install -a

echo "=== 关键包可用性 ==="
ls -d package/feeds/luci/luci 2>/dev/null && echo "luci OK" || echo "luci via feeds/luci"
ls -d package/feeds/luci/luci-theme-argon 2>/dev/null && echo "argon OK" || true
