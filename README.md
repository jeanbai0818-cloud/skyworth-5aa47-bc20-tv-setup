# 创维酷开 5AA47-BC20 电视安装记录

本仓库记录一台创维酷开电视的型号标识、ADB 开启方式、安装步骤和实际用过的 APK。

> 仓库设为私有。仓库中的 APK 属于各自开发者/厂商，保留在这里仅用于这台电视的个人维护备份；如需分发，请从原始来源下载并遵守相应许可。

## 设备信息

| 字段 | 实测值 |
|---|---|
| 电视外壳/设置中型号 | 5AA47-BC20 |
| Android ro.product.model | 5AA47_BC20 |
| Android ro.product.device | T963 |
| Android ro.product.name | skyT963_5AA46_BG22 |
| 系统 | Android 9，API 28 |
| ABI | armeabi-v7a、armeabi |
| 本次 ADB 地址 | 192.168.1.6:5555 |

5AA47-BC20 是用户可识别的电视型号；系统属性中的连字符会写成下划线。T963 和 skyT963_5AA46_BG22 是 Android 的设备/产品代号。

## 开启 ADB

在电视上依次进入：

1. 设置
2. 通用
3. 关于本机
4. 本机信息
5. 更多信息
6. 在遥控器上慢慢输入：↑ ↑ ↓ ↓ ← → ← →
7. 工厂通用设置
8. 通用设置
9. 开启 ADB

方向键之间稍停一下，等电视完成上一个按键响应再继续；连按太快时电视可能收不到完整序列，进不了工厂通用设置。

电脑与电视在同一局域网后连接。首次出现 RSA 授权框时，在电视上允许该电脑；选择“一律允许”可免去后续重复确认。

~~~sh
adb -P 5038 connect 192.168.1.6:5555
adb -P 5038 devices -l
adb -P 5038 -s 192.168.1.6:5555 shell getprop ro.product.model
~~~

本次 Mac 上的 ADB server 使用 5038 端口；如果你的 ADB 使用默认端口，将命令中的 -P 5038 去掉。电视 IP 变化时更新目标地址。

## 本次安装结果

| 应用 | 包名 | 版本 | 结果 |
|---|---|---:|---|
| DiPlay | com.shihab.diplay | 0.2.23 | 已安装 |
| FlClash ARMv7 | com.follow.clash | 0.9.7 | 已安装 |
| Google Account Manager | com.google.android.gsf.login | 7.1.2 | 已安装 |
| Google Services Framework | com.google.android.gsf | 8.0.0 | 已安装并保留 |
| Google Play services | com.google.android.gms | 26.50.31 | 已安装 |
| Google Play Store | com.android.vending | 53.4.17 | 已安装；登录故障复盘见下文 |
| 飞牛 TV | com.trim.tv | 1.5.2 | 已安装；首次启动停在用户协议页 |

APK 作为[公开 GitHub Release 附件](https://github.com/jeanbai0818-cloud/skyworth-5aa47-bc20-tv-setup/releases)按 1 MiB 小块保存，避免大请求超时。仓库本身保留教程、包清单、SHA-256 和下载/还原脚本。还原脚本会拼回 APK 并校验 SHA-256。安装脚本只安装表中成功使用的版本，不会尝试安装 GSF 9。

## 一键安装

要求电脑已安装 Android Platform Tools。电视 ADB 已开启且连接状态为 device 后运行：

~~~sh
./scripts/restore-release-packages.sh
./scripts/install-all.sh
~~~

如地址或 ADB server 端口不同：

~~~sh
TV_SERIAL=192.168.1.6:5555 ADB_SERVER_PORT=5038 ./scripts/install-all.sh
~~~

脚本按 Google 账号管理器、GSF、Play services、Play Store、DiPlay、FlClash、飞牛 TV 的顺序执行 adb install -r，不改动系统桌面或预装包。

## 记录与限制

- GSF 9 APK 曾从 APKPure 下载并尝试安装；Android 9 的 Package Manager 拒绝它，返回 INSTALL_FAILED_OLDER_SDK 和 “Requires development platform Q but this is a release platform.” 因此电视保留 GSF 8.0.0。Release 中对应的分块属于 GoogleServicesFramework-9-28-DO-NOT-INSTALL.apk，不会被一键脚本安装。
- Play Store 安装在 GSF 之后重新执行一次 adb install -r，随后 READ_GSERVICES 与 WRITE_GSERVICES 显示 granted=true。直接用 pm grant 曾返回 “not a changeable permission type”，不应靠手工授予这两个签名级权限。
- 飞牛 TV 1.5.2 首次启动进入 com.trim.tv/.ui.protocol.AgreementActivity。安装流程没有代替用户接受协议或登录 NAS。
- 本仓库不含账号、密码、VPN 配置或媒体数据。安装脚本只安装 FlClash APK，不写入订阅配置。

### Google Play 登录故障

Play Store 的“登录”最初只触发了添加 Google 账号请求，认证界面没有出现。重启后认证界面可以打开，但因为当时没有活动 VPN，Google Check-in 超时并显示服务器通信错误。用户确认恢复后，ADB 复查到电视已有活动 VPN（FlClash）。排查细节和只读状态命令见 [设备与安装流程](docs/设备与安装流程.md#google-play-登录故障复盘)。

更完整的逐步记录见 [docs/设备与安装流程.md](docs/设备与安装流程.md)，包来源与元数据见 [packages/README.md](packages/README.md)。
