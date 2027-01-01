# Windows USB 驱动常见问题排查

## 1. `fastboot devices` 无输出，设备管理器显示黄色感叹号

1. 下载并解压 Google USB Driver（或对应芯片厂商的 Android Bootloader Interface 驱动）。
2. 打开“设备管理器”，右键带感叹号的 `Android` 设备 -> “更新驱动程序”。
3. 选择“浏览我的电脑以查找驱动程序” -> “让我从计算机上的可用驱动程序列表中选取”。
4. 选择 `Android Device` -> `Android Bootloader Interface` 并确认安装。

## 2. 频繁断连或 `FAILED (Status read failed)`

- 尽量避免使用机箱前置 USB 接口或无源 USB Hub，改插主板后置 USB 2.0 接口。
- 更换支持数据传输的原生数据线，部分快充线仅支持供电。
- 在 AMD 平台主板出现 Fastboot 掉线时，可尝试外接带独立供电的 USB 2.0 扩展坞。