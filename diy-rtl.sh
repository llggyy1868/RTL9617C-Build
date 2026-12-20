
#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default

# Add luci-theme-vantage
git clone https://github.com/anothaDev/luci-theme-vantage package/luci-theme-vantage

# Add oxidns
git clone --depth=1 https://github.com/svenshi/luci-app-oxidns.git package/luci-app-oxidns

wget https://github.com/lvgyyy/oxidns-build/releases/latest/download/oxidns-aarch64-unknown-linux-musl.tar.gz

tar -xzvf oxidns-aarch64-unknown-linux-musl.tar.gz

mkdir -pv target/linux/rtl9617c/base-files/etc/config
mkdir -pv target/linux/rtl9617c/base-files/etc/oxidns
mkdir -pv target/linux/rtl9617c/base-files/usr/bin
mkdir -pv target/linux/rtl9617c/base-files/lib/upgrade/keep.d

cp -arfv config.yaml target/linux/rtl9617c/base-files/etc/oxidns/
cp -arfv oxidns target/linux/rtl9617c/base-files/usr/bin/

cp -arfv package/luci-app-oxidns/root/etc/* target/linux/rtl9617c/base-files/etc/

echo "/etc/oxidns/" > target/linux/rtl9617c/base-files/lib/upgrade/keep.d/oxidns
