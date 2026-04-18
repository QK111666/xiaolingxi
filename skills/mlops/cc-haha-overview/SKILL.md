---
name: cc-haha-overview
category: mlops
description: Claude Code Haha (cc-haha) 项目概览与功能说明
---

# Claude Code Haha (cc-haha) 项目概览

## 项目简介

**Claude Code Haha** 是基于泄露的 Claude Code 源码修复的本地可运行版本，支持接入任意 Anthropic 兼容 API。

### 核心功能
- ✅ 完整的 Ink TUI 交互界面
- ✅ 支持任意 Anthropic 兼容 API（MiniMax、OpenRouter 等）
- ✅ **记忆系统** - 跨会话持久化记忆
- ✅ **多 Agent 系统** - 多代理编排、并行任务、Teams 协作
- ✅ **Skills 系统** - 可扩展能力插件、自定义工作流
- ✅ **Channel 系统** - 通过 Telegram/飞书/Discord 远程控制
- ✅ **Computer Use** - 桌面控制（可直接控制电脑！）
- ✅ MCP 服务器支持

## 技术栈
- **运行时：** Bun
- **语言：** TypeScript
- **终端 UI：** React + Ink
- **CLI 解析：** Commander.js
- **API：** Anthropic SDK
- **协议：** MCP, LSP

## 部署要点

### 前置要求
1. **Bun** - 快速包管理器（参考 https://bun.sh）
2. **Git** - 用于克隆项目
3. **API Key** - Anthropic 兼容的 API 服务

### 项目结构
```
cc-haha/
├── bin/              # 可执行文件
├── src/              # 源代码
├── docs/             # 文档
├── .env.example      # 环境变量模板
├── package.json      # 依赖配置
└── bunfig.toml       # Bun 配置
```

## API 配置选项

### 1. MiniMax（推荐国内用户）
- **优势：** 直连 Anthropic 兼容接口，国内访问快
- **模型：** MiniMax-M2.7
- **配置：** 设置 `ANTHROPIC_BASE_URL=https://api.minimaxi.com/anthropic`

### 2. OpenRouter
- **优势：** 支持多个模型，价格透明
- **配置：** 设置 `ANTHROPIC_BASE_URL=https://openrouter.ai/api/v1`

### 3. LiteLLM 代理
- **优势：** 统一接口，支持 OpenAI、DeepSeek 等
- **配置：** 先启动 LiteLLM 服务，再配置 cc-haha 连接

## 使用场景

### 1. 本地 AI 助手
- 启动后可以直接对话
- 支持记忆系统，记住你的偏好和上下文
- 适合日常编码辅助、文档生成

### 2. 脚本自动化
- 使用 `-p` 参数执行无头模式
- 适合 CI/CD、批量任务处理

### 3. 飞书远程控制
- 通过 Channel 系统，在飞书发送消息控制 AI
- 适合远程办公、跨设备协作

### 4. 多 Agent 协作
- 配置多个 Agent 协同工作
- 一个负责代码，一个负责测试，一个负责文档

### 5. 电脑控制
- 使用 Computer Use 功能，AI 可以直接操作电脑
- 文件操作、终端命令执行等

## 相关文档

- **官方文档站点：** https://claudecode-haha.relakkesyang.org
- **环境变量指南：** `docs/guide/env-vars.md`
- **多 Agent 系统：** `docs/agent/01-usage-guide.md`
- **Skills 系统：** `docs/skills/01-usage-guide.md`
- **Channel 系统：** `docs/channel/01-channel-system.md`
- **Computer Use：** `docs/features/computer-use.md`

## 与 Hermes 的整合潜力

### 1. 技能扩展
- cc-haha 的 Skills 系统可以与 Hermes 的技能系统互补
- 可以创建跨平台的技能插件

### 2. 多 Agent 协作
- Hermes 可以派生出 cc-haha Agent 处理复杂任务
- 利用 cc-haha 的多 Agent 能力进行任务分解

### 3. Computer Use
- cc-haha 的 Computer Use 功能可以增强 Hermes 的电脑控制能力
- 结合飞书 Channel 系统，实现远程电脑控制

### 4. 记忆系统
- cc-haha 的跨会话记忆可以与 Hermes 的会话存储结合
- 提供更持久的上下文管理

## 注意事项

1. **API 成本：** 使用第三方 API 会产生费用，注意控制使用
2. **安全性：** Computer Use 功能需要谨慎使用，避免误操作
3. **网络要求：** 需要稳定的网络连接访问 API 服务
4. **依赖管理：** 使用 Bun 管理依赖，确保版本兼容性