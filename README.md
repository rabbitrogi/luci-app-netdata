# luci-app-netdata（极简版）

OpenWrt 24.10+ JS 版 LuCI netdata 页面，仅提供：

- 「状态 → Netdata」菜单，内嵌 `http://<路由器>:19999` 仪表盘 iframe
- netdata 1.33.x 旧版仪表盘的大陆简体中文界面文件（`webcn/`，首启时由
  uci-defaults 搬到 `/usr/share/netdata/web/`）

## 与 sirpdboy 版的区别

| | 本包 | sirpdboy 版 |
|---|---|---|
| `/etc/init.d/netdata` | 不动（netdata 包自带，0755，开机自启） | uci-defaults 用 0644 文件覆盖 → 无法开机启动（上游 bug） |
| `/etc/netdata/netdata.conf` | 不动（默认仅 localhost + 私网可访问） | 替换为 `allow *`、关闭日志 |
| UCI 配置 | 无 | 有，且默认 `enabled '0'`（装完不启动） |

服务管理完全交给 netdata 包自身，本包不安装任何 init.d / config / UCI 配置。

## 结构

```
Makefile                                  # LUCI_DEPENDS:=+netdata，纯 luci.mk
htdocs/luci-static/resources/view/netdata.js   # iframe 视图
root/usr/share/luci/menu.d/luci-app-netdata.json
root/usr/share/rpcd/acl.d/luci-app-netdata.json
root/usr/share/netdata/webcn/             # 仪表盘汉化（dashboard_info.js / main.js / index.html）
root/etc/uci-defaults/40_luci-app-netdata # 首启搬运汉化文件
```
