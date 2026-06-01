# cc-notify

Claude Code Windows Toast 通知插件，在任务完成、权限确认和错误时发送 Windows 原生通知。

## 功能

- ✅ 任务完成通知
- ⚠️ 权限确认提醒
- ❌ 错误通知（紧急提示音）

## 依赖

- [BurntToast](https://github.com/Windos/BurntToast) PowerShell 模块

安装 BurntToast：

```powershell
Install-Module -Name BurntToast -Scope CurrentUser
```

## 安装

1. 克隆仓库：

```powershell
git clone https://github.com/<your-username>/cc-notify.git
```

2. 将 `scripts/notify.ps1` 复制到 Claude Code 配置目录：

```powershell
Copy-Item scripts/notify.ps1 -Destination "$env:USERPROFILE\.claude\scripts\"
```

3. 在 `~/.claude/settings.json` 中配置 hooks：

```json
{
  "hooks": {
    "Notification": [
      {
        "command": "powershell.exe -NoProfile -ExecutionPolicy Bypass -File \"$env:USERPROFILE\\.claude\\scripts\\notify.ps1\""
      }
    ],
    "Stop": [
      {
        "command": "powershell.exe -NoProfile -ExecutionPolicy Bypass -File \"$env:USERPROFILE\\.claude\\scripts\\notify.ps1\""
      }
    ]
  }
}
```

## 通知类型

| 类型 | 标题 | 提示音 |
|------|------|--------|
| 权限确认 | Claude Code - Confirm | Reminder |
| 错误/失败 | Claude Code - Error | Emergency |
| 任务完成 | Claude Code - Done | Default |

## 注意事项

- Claude Code 在 Windows 上通过 **bash** 运行 hooks，而不是 PowerShell
- 脚本使用 `[Console]::In.ReadToEnd()` 读取 stdin
- **不要使用 `try/catch` 块** - 会导致 stdin 流被消耗

## 许可证

MIT
