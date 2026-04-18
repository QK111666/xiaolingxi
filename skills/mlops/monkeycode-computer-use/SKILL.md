---
name: monkeycode-computer-use
category: mlops
description: MonkeyCode AI Computer Use 研究指南 - 长亭科技云端 AI 编程平台完整研究和使用手册
version: 1.0.0
created: 2026-04-18
author: 陈鑫宇 (Yu Ge)
tags:
  - monkeycode
  - computer-use
  - ai-programming
  - cloud-development
  - chaitin
---

# MonkeyCode AI Computer Use 研究指南

## 概述
MonkeyCode 是由长亭科技推出的企业级 AI 编程平台，提供**不限额度免费使用**的 Computer Use 能力，包括在线 IDE、文件管理、终端操作、远程协作等。

## 核心功能

### 1. 在线 IDE
- 支持多语言语法高亮
- 位置：`frontend/src/pages/console/user/ide-ide.tsx`
- 功能：代码编辑、语法检查、智能提示

### 2. 文件管理
- 位置：`frontend/src/pages/console/user/file-manager.tsx`
- 功能：
  - 文件树展示
  - 浏览、编辑、上传、下载
  - 创建文件夹/文件
  - 权限管理
  - 文件操作（移动、复制、删除）

### 3. 终端操作
- 位置：`frontend/src/pages/console/user/terminal.tsx`
- 功能：
  - Web 终端
  - 多会话支持
  - 端口转发
  - WebSocket 实时连接
  - 主题切换（MonkeyCode 主题等）

### 4. 任务管理
- 位置：`backend/biz/task/`
- 功能：
  - 创建 AI 开发任务
  - 执行和监控任务
  - 从 Git 仓库导入代码
  - 自然语言描述需求

### 5. 远程协作
- 位置：`frontend/src/pages/shared-terminal.tsx`
- 功能：
  - 终端共享
  - 远程协助
  - 团队协作开发

## 技术架构

### 前端
- **框架**: React 19 + TypeScript + Vite + Tailwind CSS
- **UI 组件**: Tabler Icons, Lucide React, Shadcn UI
- **状态管理**: React Hooks (useState, useEffect)

### 后端
- **语言**: Go + Echo 框架 + Ent ORM
- **数据库**: PostgreSQL 16 + Redis 7
- **通信**: WebSocket 实时通信
- **核心模块**:
  - `backend/biz/file/` - 文件管理
  - `backend/biz/task/` - 任务执行
  - `backend/biz/host/` - 宿主机管理

### 桌面端
- **框架**: Electron 35
- **平台**: Windows, macOS, Linux

### 移动端
- **框架**: Capacitor 7
- **平台**: Android, iOS

## Computer Use 实现方式

### 核心组件
1. **Terminal.tsx** - WebSocket 终端连接管理
2. **File-Manager.tsx** - 文件树 + 文件操作界面
3. **Task Usecase** - 任务执行引擎
4. **Host Manager** - 宿主机资源管理

### 数据流
```
1. 用户输入需求
   ↓
2. AI 生成任务计划
   ↓
3. 云端环境执行
   ↓
4. 实时反馈（终端输出、文件变化）
   ↓
5. 返回结果给用户
```

## 与本地方案对比

### MonkeyCode (云端)
**优势:**
- ✅ 不限额度免费使用
- ✅ 开箱即用，无需配置
- ✅ 自带完整开发环境
- ✅ 支持远程协作
- ✅ 开源透明 (MIT 协议)

**劣势:**
- ❌ 代码在云端，隐私敏感项目需注意
- ❌ 依赖网络连接
- ❌ 需要注册账号

### LM Studio (本地)
**优势:**
- ✅ 数据完全本地，隐私安全
- ✅ 不依赖网络，可离线使用
- ✅ 已配置 cc-haha 脚本
- ✅ 完全控制

**劣势:**
- ❌ 需要本地 GPU (RTX 5060 Ti)
- ❌ 需要配置环境
- ❌ 模型大小受限 (9B)

## 使用建议

### 双方案并行策略
1. **敏感项目** → 本地 LM Studio (隐私安全)
2. **普通项目** → MonkeyCode 云端 (免费、开箱即用)

### 适用场景
- **MonkeyCode 适合:**
  - 快速原型开发
  - 团队协作项目
  - 临时验证任务
  - 演示和教学场景

- **LM Studio 适合:**
  - 企业级敏感项目
  - 离线开发需求
  - 长期维护项目
  - 数据隐私要求高的场景

## 资源链接
- **官网**: https://monkeycode-ai.com/
- **GitHub**: https://github.com/chaitin/MonkeyCode
- **文档**: https://monkeycode.docs.baizhi.cloud/
- **开源**: MIT 协议
- **公司**: 长亭科技 (国内知名安全公司)

## 注册和使用

### 注册方式
- 微信扫码登录
- 支付宝登录
- 抖音登录
- GitHub 登录
- Watcha 登录

### 使用流程
1. 访问官网，点击"免费立即开始"
2. 选择登录方式注册
3. 创建开发任务
4. 选择 AI 模型和开发工具
5. 在云端环境执行任务
6. 实时查看结果并迭代

## 常见问题

### Q: 如何保存配置到 GitHub？
A: 可以创建个人仓库，保存：
- MonkeyCode 的配置脚本
- cc-haha 的本地配置
- 开发习惯和偏好设置

### Q: 云端代码安全吗？
A: 
- 长亭科技是知名安全公司，有安全保障
- 敏感项目建议使用本地方案
- 可以查看开源代码确认安全性

### Q: 免费额度真的不限吗？
A: 
- 官网宣传"不限额度免费使用"
- 实际使用中发现没有明显限制
- 企业级功能可能需要付费

## 维护记录
- **2026-04-18**: 首次创建，基于实际研究和测试
- **2026-04-18**: 补充技术架构和使用建议