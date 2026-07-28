# SPDX-License-Identifier: Apache-2.0
#
# 极简版 luci-app-netdata：只提供 LuCI 菜单 + 仪表盘 iframe 视图。
# 服务管理完全交给 netdata 包自带的 init 脚本（开机自启），
# 本包不安装/替换任何 init.d、config 文件。

include $(TOPDIR)/rules.mk

LUCI_TITLE:=LuCI support for Netdata
LUCI_DEPENDS:=+netdata
LUCI_PKGARCH:=all

PKG_NAME:=luci-app-netdata
PKG_VERSION:=1.0
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot signature
