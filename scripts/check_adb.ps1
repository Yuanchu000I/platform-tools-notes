Write-Host "=== Android Platform-Tools 环境自检 ===" -ForegroundColor Cyan

$adb = Get-Command adb -ErrorAction SilentlyContinue
$fastboot = Get-Command fastboot -ErrorAction SilentlyContinue

if ($adb) {
    Write-Host "[OK] ADB 路径: $($adb.Source)" -ForegroundColor Green
    adb version
} else {
    Write-Host "[ERR] 未在 PATH 中找到 adb，请检查环境变量配置。" -ForegroundColor Red
}

if ($fastboot) {
    Write-Host "[OK] Fastboot 路径: $($fastboot.Source)" -ForegroundColor Green
    fastboot --version
} else {
    Write-Host "[ERR] 未在 PATH 中找到 fastboot，请检查环境变量配置。" -ForegroundColor Red
}

if ($adb) {
    Write-Host "`n当前已连接的 ADB 设备：" -ForegroundColor Yellow
    adb devices
}