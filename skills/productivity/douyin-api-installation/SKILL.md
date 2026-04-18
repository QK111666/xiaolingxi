---
name: douyin-api-installation
category: productivity
description: 自动化安装和配置 Douyin_TikTok_Download_API 项目，支持通过 Feishu 自动同步进度
version: 1.0
---

# 抖音 API 项目安装技能

## 概述
自动化安装和配置 Douyin_TikTok_Download_API 项目，支持通过 Feishu 自动同步进度。

## 触发条件
当用户需要安装抖音数据抓取工具时，自动执行此流程。

## 前置条件
- ✅ VPN 已开启 (用户会提前告知)
- ✅ Python 3.8+ 已安装
- ✅ Git 已安装
- ✅ Feishu 连接正常

## 安装步骤

### 1. 克隆项目 (推荐方式)
```bash
cd /mnt/d/Hermes
git clone https://github.com/Evil0ctal/Douyin_TikTok_Download_API.git
```

**备选方案 A**: 如果 git clone 超时，使用 curl 下载 ZIP:
```bash
cd /mnt/d/Hermes
curl -L -o douyin_api.zip https://github.com/Evil0ctal/Douyin_TikTok_Download_API/archive/refs/heads/main.zip
python3 -m zipfile -e douyin_api.zip .
mv Douyin_TikTok_Download_API-main Douyin_TikTok_Download_API
rm douyin_api.zip
```

**备选方案 B**: 如果 unzip 不可用，使用 Python 解压:
```bash
cd /mnt/d/Hermes
curl -L -o douyin_api.zip https://github.com/Evil0ctal/Douyin_TikTok_Download_API/archive/refs/heads/main.zip
python3 -c "import zipfile; zipfile.ZipFile('douyin_api.zip').extractall('.'); import os; os.rename('Douyin_TikTok_Download_API-main', 'Douyin_TikTok_Download_API')"
rm douyin_api.zip
```

**注意**: 需要 VPN 才能访问 GitHub

### 2. 进入项目目录
```bash
cd /mnt/d/Hermes/Douyin_TikTok_Download_API
```

### 3. 创建 Python 虚拟环境 (推荐)
```bash
python3 -m venv venv
source venv/bin/activate
```

### 4. 安装依赖
```bash
pip install -r requirements.txt
```

**注意**: 如果 `pip3` 命令不可用，使用 `python3 -m pip` 代替:
```bash
python3 -m pip install -r requirements.txt
```

**常见问题**: 依赖包可能与现有 Hermes 环境有版本冲突 (如 httpx、pydantic)，但只要核心功能正常即可，不必强求完全兼容。

### 5. 查看配置文件
```bash
cat config.yaml
```

### 6. 配置 API (根据实际需求修改)
编辑 `config.yaml`:
- 设置 API 端口
- 配置代理 (如果需要)
- 设置输出目录

### 7. 启动服务
```bash
python start.py
```

## Feishu 进度同步

### 同步频率
- 每 20 分钟自动汇报一次
- 关键步骤完成后立即汇报

### 同步内容模板
```
📍 当前进度汇报 (第 N 次)

时间：{当前时间}

✅ 已完成:
1. {已完成步骤}
2. {已完成步骤}

⏳ 进行中:
- {当前进行中的步骤}

📋 下一步计划:
1. {下一步}
2. {下一步}

💬 需要用户做什么:
{具体需求}

下次汇报时间：约 20 分钟后
状态：{当前状态}
```

## 常见问题处理

### 1. Git 克隆超时
- 确认 VPN 已开启
- 使用国内镜像源 (如果可用)
- 尝试手动下载 ZIP 包 (见备选方案)

### 2. unzip 命令不可用
- 使用 Python 的 zipfile 模块解压 (见备选方案 B)
- 或者在 WSL 中安装: `sudo apt install unzip`

### 3. pip3 命令不可用
- 使用 `python3 -m pip` 代替:
  ```bash
  python3 -m pip install -r requirements.txt
  ```

### 4. Python 依赖安装失败
- 检查 Python 版本
- 更新 pip: `python3 -m pip install --upgrade pip`
- 使用国内镜像源：`pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple`

### 5. 依赖包版本冲突
- 某些包 (如 daytona、mcp、openai) 可能与现有 Hermes 环境有版本冲突
- 只要核心功能正常即可，不必强求完全兼容

### 6. API 启动失败
- 检查端口是否被占用
- 查看日志文件
- 确认配置文件正确
- 确保 VPN 已开启 (某些 API 需要访问外部服务)

## 使用示例

### 用户说："帮我安装抖音 API"
→ 自动执行此技能的所有步骤

### 用户说："如何同步进度到 Feishu"
→ 发送进度汇报消息

### 用户说："VPN 已开启"
→ 继续执行被中断的步骤

## 注意事项
- 所有操作在 WSL 环境进行
- 项目存储在 `/mnt/d/Hermes/` (用户 D 盘)
- 需要用户配合开启 VPN
- 定期同步进度避免用户等待焦虑

## 扩展功能
- 可以添加定时任务自动抓取抖音数据
- 可以集成到 Hermes 的 cronjob 系统
- 可以创建 API 调用脚本供其他工具使用