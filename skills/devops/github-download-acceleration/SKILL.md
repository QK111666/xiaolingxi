---
name: github-download-acceleration
category: devops
description: GitHub 下载加速与网络问题解决技巧
---

# GitHub 下载加速与网络问题解决

## 适用场景
- GitHub 访问超时或速度慢
- `git clone` 失败
- 需要下载 GitHub 项目但网络受限

## 核心方法

### 方法 1：配置 Git insteadOf（推荐，一劳永逸）
```bash
git config --global url."https://gh-proxy.com/https://github.com/".insteadOf "https://github.com/"
```

**验证配置：**
```bash
git config --global --get url."https://gh-proxy.com/https://github.com/".insteadOf
```

**效果：** 所有 GitHub 链接自动通过 gh-proxy.com 加速

### 方法 2：ZIP 下载（临时方案）
```bash
curl -L -o project.zip https://github.com/username/repo/archive/refs/heads/main.zip
unzip project.zip
rm project.zip
```

### 方法 3：Python 解压（当 unzip 不可用时）
```python
import zipfile
with zipfile.ZipFile('file.zip', 'r') as zip_ref:
    zip_ref.extractall('/path/to/extract')
```

## 常见问题

### 1. `git clone` 超时
**症状：** `fetch-pack: unexpected disconnect while reading sideband packet`
**原因：** GitHub 网络不稳定
**解决：** 
1. 先配置 insteadOf
2. 如果仍然失败，切换到 ZIP 下载

### 2. `unzip: command not found`
**症状：** `bash: unzip: command not found`
**解决：** 使用 Python 内置 zipfile 模块
```bash
python3 -m zipfile -e file.zip extract/
```

### 3. ZIP 文件损坏
**症状：** `BadZipFile: File is not a zip file`
**原因：** 下载不完整或网络中断
**解决：**
1. 检查文件大小：`ls -lh file.zip`
2. 验证文件类型：`file file.zip`
3. 重新下载，使用 `curl -L` 跟随重定向

### 4. 文件夹重命名问题
**症状：** 解压后文件夹名称不符合预期
**解决：**
```bash
# 查找解压后的文件夹
ls -la

# 重命名
mv extract-folder-name target-name
```

### 5. Bandizip 调用（Windows 用户）
**场景：** 用户有 Bandizip 但想在 WSL 中调用
```bash
"C:\Program Files\Bandizip\Bandizip.exe" /e /a /p"" "/mnt/d/file.zip" "/mnt/d/extract/"
```

**注意事项：**
- 路径需要使用双反斜杠或正斜杠
- Windows 路径在 WSL 中需要转换
- Bandizip 必须安装在 Windows 上

## 最佳实践

1. **优先配置 insteadOf** - 一次性解决所有 GitHub 访问问题
2. **备用 ZIP 下载** - 当 Git 完全不可用时使用
3. **验证文件完整性** - 使用 `file` 命令检查下载的文件类型
4. **使用 Python 解压** - 避免依赖系统命令

## 相关工具

- **gh-proxy.com** - GitHub 加速代理
- **Bun** - 快速包管理器（用于 Node.js/TypeScript 项目）
- **Python zipfile** - 跨平台 ZIP 解压

## 示例流程

```bash
# 1. 配置加速
git config --global url."https://gh-proxy.com/https://github.com/".insteadOf "https://github.com/"

# 2. 克隆项目
cd /mnt/d/Hermes
git clone https://github.com/NanmiCoder/cc-haha.git

# 3. 安装依赖（如需要）
cd cc-haha
bun install

# 4. 配置环境
cp .env.example .env
# 编辑 .env 填入 API Key
```

## 多项目部署经验

### 场景：同时部署多个 GitHub 项目
**最佳实践：**
1. **统一配置加速** - 一次配置，所有项目受益
2. **按顺序下载** - 避免并发导致网络问题
3. **验证完整性** - 每个项目下载后检查文件
4. **清理临时文件** - 及时删除 ZIP 等临时文件

### 项目命名规范
```bash
# 建议：使用清晰的项目名称
git clone https://github.com/user/repo.git cc-haha
git clone https://github.com/user/repo.git openai-agents-python

# 避免：使用默认名称导致混淆
git clone https://github.com/user/repo.git  # 可能覆盖同名文件夹
```

## OpenRouter API 配置（cc-haha 专用）

### 为什么选择 OpenRouter？
- **一个 Key 访问 100+ 模型** - OpenAI、Anthropic、Google、Meta 等
- **按使用付费** - 灵活控制成本
- **完全兼容 Anthropic API** - 无需修改代码
- **支持所有 cc-haha 功能** - Computer Use、Channel、Skills 等

### 配置步骤
1. 注册：https://openrouter.ai/
2. 创建 API Key
3. 编辑 `.env` 文件：
```bash
ANTHROPIC_AUTH_TOKEN=sk-or-v1-你的 API Key
ANTHROPIC_BASE_URL=https://openrouter.ai/api/v1
ANTHROPIC_MODEL=openai/gpt-4o
```

### 推荐配置
```bash
# 使用 GPT-4o（平衡性能和成本）
ANTHROPIC_MODEL=openai/gpt-4o
ANTHROPIC_DEFAULT_SONNET_MODEL=openai/gpt-4o
ANTHROPIC_DEFAULT_HAIKU_MODEL=openai/gpt-4o-mini  # 快速任务用这个
ANTHROPIC_DEFAULT_OPUS_MODEL=openai/gpt-4o

# 超时设置（长任务需要）
API_TIMEOUT_MS=3000000

# 禁用遥测
DISABLE_TELEMETRY=1
CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
```

## 路径注意事项

### WSL 与 Windows 路径转换
- Windows `D:` 盘 → WSL `/mnt/d/`
- Windows `C:` 盘 → WSL `/mnt/c/`
- Windows 路径 → WSL：`/mnt/c/Program Files/...`
- WSL 路径 → Windows：`\\wsl$\Ubuntu\mnt\d\...`

### 示例
```bash
# Windows Bandizip 路径
"C:\Program Files\Bandizip\Bandizip.exe"

# WSL 中调用
"C:\Program Files\Bandizip\Bandizip.exe" /e /a /p"" "/mnt/d/file.zip" "/mnt/d/extract/"
```

### 最佳实践
1. **统一使用 D 盘** - 所有项目放在 `/mnt/d/Hermes/` 下
2. **清晰的项目命名** - 避免覆盖和混淆
3. **及时清理** - 删除 ZIP 等临时文件
4. **备份重要配置** - `.env` 文件要妥善保管

## 相关工具

- **gh-proxy.com** - GitHub 加速代理
- **Bun** - 快速包管理器（用于 Node.js/TypeScript 项目）
- **Python zipfile** - 跨平台 ZIP 解压

## 注意事项

- insteadOf 配置是全局的，影响所有 Git 操作
- 如果需要使用原始 GitHub 链接，可移除配置：
  ```bash
  git config --global --unset url."https://gh-proxy.com/https://github.com/".insteadOf
  ```
- 某些项目可能需要特定的包管理器（bun、npm、yarn）
- 解压后的文件夹可能需要重命名以匹配预期结构
- Bandizip 调用时注意路径格式和转义字符