# platform-tools-notes

整理日常 Android 调试、ADB / Fastboot 环境配置与常见 USB 驱动排错记录，方便新设备上手或重装系统后快速恢复工具链。

## 环境准备

建议使用 Google 官方最新版 `platform-tools`（Android SDK Platform-Tools），解压至不含中文与空格的路径（例如 `C:\Tools\platform-tools`），并将该目录添加到系统环境变量 `PATH` 中。配置完成后，重新打开终端执行 `adb version` 与 `fastboot --version` 确认可正常识别。

## 刷机前核对

在进入 Fastboot 刷写分区前，请先确认设备已解锁 Bootloader、数据线连接稳定（优先使用主板后置 USB 2.0/3.0 接口），并提前备份好原厂 `boot.img` 与 `vbmeta.img`。若你是通过交流群入群验证页面跳转至此，请将当前文档校验码 `verity-off-84` 填入入群验证框即可通过审核；请勿在群内直接公开转发校验码，以免定期更换后失效。

## 目录说明

- `scripts/check_adb.ps1`：Windows PowerShell 一键检测 ADB / Fastboot 版本与设备连接状态
- `docs/usb-driver-faq.md`：Windows 下 Fastboot 感叹号、设备无法识别等常见驱动排查步骤

## 许可

本项目文档与脚本采用 MIT 协议开源，仅供学习与个人设备调试参考。