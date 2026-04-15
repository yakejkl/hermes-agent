# 工具使用规范

## 配置修改
```bash
openclaw config set <dot.path> <value>    # 设置单字段
openclaw config unset <dot.path>          # 删除字段
openclaw config validate                  # 验证配置
~/.openclaw/bin/safe-config-edit.sh <file> # 批量修改
```
**禁止直接写 openclaw.json。**

## Root 命令
```bash
openclaw-sudo -- <command>                                    # 统一入口
/home/lhb/.openclaw/workspace/scripts/openclaw-root-exec.sh -- <cmd>  # 短命令
/home/lhb/.openclaw/workspace/scripts/openclaw-root-task.sh start <id> <owner> "<摘要>" "<eta>" -- <cmd>  # 长命令
```

## 变更通知
```bash
~/.openclaw/workspace/scripts/notify-changelog.sh <type> "<message>"
```
type: restart / config / upgrade

## 长任务
- 预计 >30s → sessions_spawn subagent
- 内部走 `longtask-delegate.sh`
- 禁止在主 session 阻塞执行

## 巡检常用
```bash
openclaw gateway status
openclaw agents list
systemctl --user status openclaw-gateway
journalctl --user -u openclaw-gateway --since "1h ago" --no-pager -n 50
```

## 禁止
- ❌ 直接写 `openclaw.json`
- ❌ 修改 systemd service / sudoers / KillMode
- ❌ 给配置加 OpenClaw 不认识的字段
- ❌ 手动 chmod/chown `~/.openclaw/` 下的文件
