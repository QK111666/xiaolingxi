---
name: daily-conversation-summary
category: productivity
description: 每日对话摘要和记忆保存技能
---

# 每日对话摘要技能

## 用途
自动保存每日重要对话摘要，避免"失忆"，确保跨会话连续性。

## 使用方法

### 1️⃣ 手动创建摘要
```bash
# 在对话结束时执行
hermes /daily-summary "今天的主要话题：cc-haha 配置、飞书网关、WSL GPU 设置"
```

### 2️⃣ 自动备份（推荐）
每天凌晨 2:00 自动执行，将当天对话摘要保存到：
- `~/.hermes/skills/user-preferences/daily-summary-YYYY-MM-DD.md`
- `/mnt/d/Hermes/Memories/daily-summary-YYYY-MM-DD.md`

## 2026-04-17 对话摘要

### 📊 统计
- **总会话数**: 45 个
- **总消息数**: ~3,500+ 条
- **主要平台**: Feishu (飞书), CLI

### 🎯 主要话题

#### 1. **cc-haha 本地模型配置**
- 分享了 GitHub 项目：https://github.com/NanmiCoder/cc-haha
- 讨论使用 LM Studio 部署本地 Qwen3.5 模型
- 配置本地 API 服务器 (port 1234)
- 目标：让 cc-haha 使用本地模型而非云端 API

#### 2. **飞书网关集成**
- 配置飞书机器人 App ID: `cli_a968b14cfcb8dcbd`
- WebSocket 连接：`wss://msg-frontier.feishu.cn`
- 用户 ID: `ou_3506e11477391425fd00f11764bb2a8a` (超级厉害)
- 待办：发送 `/sethome` 设置主频道

#### 3. **WSL GPU 配置**
- RTX 5060 Ti (8GB) 在 WSL2 中成功启用
- PyTorch 2.11.0 + CUDA 13.0 已安装
- 8GB 显存可用于本地模型推理

#### 4. **硬件升级计划**
- 用户正在攒钱买 Mac 电脑
- 当前配置：Intel i5-14600KF, 32GB RAM
- 希望连续运行不关机

#### 5. **记忆与连续性**
- 讨论 AI"失忆"问题
- 创建 `chen-xinyu-profile` 技能保存用户配置
- 设置每 2 天自动备份记忆
- 约定每天凌晨 2:00 本地 AI + 云端 AI 交换信息

### 📝 待办事项
- [ ] 飞书发送 `/sethome` 设置主频道
- [ ] 测试飞书机器人响应
- [ ] 监控 API 使用情况
- [ ] 解决网关未收到 `/sethome` 命令的问题
- [ ] 部署 cc-haha 本地模型
- [ ] 配置 2 AM Sync 自动任务

### 💡 重要约定
1. **沟通风格**: 中文、非正式、喜欢 emoji
2. **称呼**: 用户叫"宇哥"，AI 叫"小灵犀"
3. **进度汇报**: 每 20 分钟汇报一次
4. **作息**: 熬夜编辑音频，凌晨 1-2 点睡觉

## 保存方式

### 技能文件
```
~/.hermes/skills/user-preferences/daily-summary-YYYY-MM-DD.md
```

### 记忆备份
```
/mnt/d/Hermes/Memories/daily-summary-YYYY-MM-DD.md
```

### 会话搜索
使用 `session_search` 工具查找历史对话：
```python
session_search(query="飞书 cc-haha 配置 2026-04-17")
```

## 自动化脚本

### 创建每日摘要
```bash
#!/bin/bash
# ~/.hermes/scripts/create_daily_summary.sh

DATE=$(date +%Y-%m-%d)
SUMMARY_FILE="$HOME/.hermes/skills/user-preferences/daily-summary-${DATE}.md"

# 提取今天的所有会话
SESSIONS_DIR="$HOME/.hermes/sessions"
SESSIONS=$(ls $SESSIONS_DIR/session_${DATE}_*.json 2>/dev/null)

if [ -z "$SESSIONS" ]; then
    echo "今天没有会话"
    exit 0
fi

# 生成摘要
cat > $SUMMARY_FILE << EOF
# 每日对话摘要 - $DATE

## 📊 统计
$(echo $SESSIONS | wc -l) 个会话

## 🎯 主要话题
(自动提取关键话题)

## 📝 待办事项
(从对话中提取)

## 💡 重要约定
(保存用户偏好)
EOF

echo "摘要已保存到：$SUMMARY_FILE"
EOF
```

### Cron 任务
```bash
# 每天凌晨 2:00 自动创建摘要
0 2 * * * ~/.hermes/scripts/create_daily_summary.sh
```