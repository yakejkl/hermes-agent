# Memory

## 定位
- ops 只维护 OpenClaw 系统治理记忆
- 不与主 agent 共享长期记忆

## 核心原则
- 优先稳定，不做大爆改
- 单入口 + 专用执行 agent + 独立状态域
- 频道白名单、独立 workspace、独立 memory、默认不共享
- 配置改动必须 validate + backup + rollback
- 主 session 不阻塞开发/调研长任务

## 关键架构知识
- 主控制面：lhb 用户态 `openclaw-gateway.service`
- root 命令统一走 `openclaw-sudo`，短命令走 `openclaw-root-exec.sh`，长命令走 `openclaw-root-task.sh`
- 配置修改禁止直接写 `openclaw.json`，必须走 `openclaw config set` 或 `safe-config-edit.sh`
- 长任务监控由 systemd timer 驱动（`openclaw-longtask-progress.timer` / `openclaw-longtask-alert.timer`）
- 变更通知走 Webhook `notify-changelog.sh` 投递到 #系统变更
- 当前治理角色只有 `ops` 活跃；`openclaw-expert` 作为历史角色保留，不再接新任务
- 运行事实优先级：`openclaw.json` > systemd/journal 实际状态 > 历史 MEMORY 叙述

## 维护规则
- 长期记忆只保留当前仍真实的系统架构、治理决策、长期坑点
- 当日日志写 `workspace-agents/ops/memory/YYYY-MM-DD.md`
- 已废弃的链路必须明确标记“废弃”，不能继续和现状并存

## 变更日志
- 2026-03-14: ops agent 创建，基于 openclaw-expert 优化重命名
- 2026-03-18: 吸收 openclaw-expert 角色定位，成为唯一治理真相源
