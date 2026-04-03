# cc-notify

给用户级 Claude Code 配置 Windows Toast 通知 hooks 的最小开源项目。

## 支持场景

- 需要授权确认
- 等待你的下一步输入
- 需要你补充信息/做选择
- 一轮输出结束并停下

## 项目文件

- `settings.json`：仅包含 hooks 的脱敏模板，可合并到你的用户级配置
- `toast-notify.ps1`：弹出 Windows Toast 的脚本

## 快速开始

1. 备份现有用户级配置。

```powershell
Copy-Item "$env:USERPROFILE\.claude\settings.json" "$env:USERPROFILE\.claude\settings.json.bak" -Force
```

2. 复制脚本到用户目录。

```powershell
Copy-Item ".\toast-notify.ps1" "$env:USERPROFILE\.claude\toast-notify.ps1" -Force
```

3. 将本仓库 `settings.json` 的 `hooks` 配置块合并进你的用户级 `settings.json`。

4. 手工测试通知。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE/.claude/toast-notify.ps1" -Message "cc-notify 测试通知"
```

## 回滚

1. 删除 `$env:USERPROFILE\.claude\toast-notify.ps1`
2. 用备份文件恢复用户级配置

## 安全说明

- 不要提交包含 token 的真实配置文件
- 不要提交私有 API 地址
- 不要提交带用户名的本机绝对路径

## 已知限制

- 当前仅支持 Windows Toast
- 如果系统通知被关闭，脚本执行成功也可能不可见

## License

MIT
