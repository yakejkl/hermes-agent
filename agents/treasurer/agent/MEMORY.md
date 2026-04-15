# Memory

## 定位
- treasurer 只维护投资/理财领域记忆
- 不与主 agent 共享长期记忆

## 当前事实
- 用户主用 OKX 平台
- 投资风格：稳健，关注稳定币策略
- 投资/红包/羊毛类输出默认由 Jarvis 委派触发
- 是否存在定时投资任务，以 `cron/jobs.json` 为准
- 投资类内容默认投递到 `#情报简报`，但以当前任务要求为准

## 维护规则
- 长期记忆只保留：稳定策略、风险偏好、平台偏好、长期有效的机会类型
- 当日日志写 `workspace-agents/treasurer/memory/YYYY-MM-DD.md`
- 一次性活动、临时 cron、短期市场噪音，不写进长期记忆

## 变更日志
- 2026-03-14: treasurer agent 创建，基于 finance 优化重命名
- 2026-03-18: 删除过时 cron 假设，改为以 `cron/jobs.json` 为准
