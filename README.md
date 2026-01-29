# ACE Limiter v3.0 — 修复版（完整）

本包包含：
- `ACE_Limiter.ps1`（已修复为 **PowerShell 5.1 兼容版**，替换了 `[IntPtr]::new()` 为 `[IntPtr]` 强制转换）
- `build.ps1`（本地一键打包为 EXE，参数适配 **ps2exe 1.0.17**）
- `ace.ico`（示例图标，可替换）
- `.github/workflows/build.yml`（GitHub Actions 自动构建 EXE）

## 本地打包（推荐）
在此目录打开**管理员 PowerShell**，执行：

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
./build.ps1
```

- 若要显示控制台窗口：`./build.ps1 -Console`
- 若要自定义图标：`./build.ps1 -Icon ./my_icon.ico`

## GitHub Actions 自动构建
将整个目录推送到 GitHub 仓库后，进入 **Actions → Build ACE_Limiter.exe → Run workflow**。构建产物 `ACE_Limiter.exe` 可在 Artifacts 下载。

## 备注
- 运行 EXE 时会弹出 UAC（脚本内已实现提权，属正常行为）。
- 日志写入：`%TEMP%/ACE_Limiter.log`。
