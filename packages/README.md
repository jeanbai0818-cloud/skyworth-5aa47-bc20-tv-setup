# APK 清单

这些是本次 5AA47-BC20 电视上实际安装的 APK，以及一个明确标记为未安装的兼容性测试包。

| 文件 | Android 包名 | 版本 | 设备适配 / 来源 |
|---|---|---:|---|
| DiPlay-0.2.23.apk | com.shihab.diplay | 0.2.23 | 官方 GitHub Releases；Android 7.0/API 24+ |
| FlClash-0.9.7-armv7.apk | com.follow.clash | 0.9.7 | ARMv7；FlClash 官方下载页 |
| GoogleAccountManager-7.1.2.apk | com.google.android.gsf.login | 7.1.2 | APKPure |
| GoogleServicesFramework-8.0.0.apk | com.google.android.gsf | 8.0.0 | APKPure；本机可用版本 |
| GooglePlayServices-26.50.31-armv7.apk | com.google.android.gms | 26.50.31 | APKMirror；armeabi-v7a，320/213 dpi |
| GooglePlayStore-53.4.17-multiarch.apk | com.android.vending | 53.4.17 | APKMirror；multi-arch、nodpi |
| FNTV-1.5.2.apk | com.trim.tv | 1.5.2 | 飞牛官网 Android TV 下载项 |
| GoogleServicesFramework-9-28-DO-NOT-INSTALL.apk | com.google.android.gsf | 9 | APKPure；Android 9 实机拒绝安装，不能用于安装脚本 |

来源页：

- DiPlay：<https://github.com/shihabal3amri/DiPlay/releases>
- FlClash：<https://flclash.cc/en/download>
- Google Account Manager：<https://apkpure.net/google-account-manager/com.google.android.gsf.login>
- Google Services Framework：<https://apkpure.net/google-services-framework/com.google.android.gsf>
- Google Play services Android TV：<https://www.apkmirror.com/apk/google-inc/google-play-services-android-tv/>
- Google Play Store Android TV：<https://www.apkmirror.com/apk/google-inc/google-play-store-android-tv/>
- 飞牛 TV：<https://fnnas.com/download?key=media_app>

APK 在 GitHub Release 中按 1 MiB 分块保存。运行 scripts/restore-release-packages.sh 会下载分块、拼回本表中的 APK，并用 SHA256SUMS 校验。下载渠道只说明本次来源；APK 版权和使用许可仍归各软件的开发者/厂商。
