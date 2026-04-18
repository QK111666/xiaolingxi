---
name: local-llm-deployment-troubleshooting
category: devops
description: Troubleshooting guide for local LLM deployment with cc-haha and LM Studio, including session memory management
---

# Local LLM Deployment Troubleshooting

## Overview
This skill documents the troubleshooting process for deploying local LLMs with cc-haha and LM Studio, including common issues and solutions discovered during deployment.

## Deployment Workflow

### Step 1: Verify WSL GPU Configuration
```bash
# Check if GPU is accessible in WSL
nvidia-smi

# If not found, check Windows .wslconfig
# Location: C:\Users\<username>\.wslconfig
```

### Step 2: Install CUDA and PyTorch
```bash
# Install CUDA toolkit
sudo apt-get update
sudo apt-get install -y cuda-toolkit-12-0

# Install PyTorch with CUDA
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Verify GPU acceleration
python -c "import torch; print(f'CUDA: {torch.cuda.is_available()}, GPU: {torch.cuda.get_device_name(0) if torch.cuda.is_available() else \"N/A\"}')"
```

### Step 3: Clone cc-haha Repository
```bash
# Create directory structure
mkdir -p ~/.hermes/hermes-agent

# Clone cc-haha
git clone https://github.com/NanmiCoder/cc-haha.git ~/.hermes/hermes-agent/cc-haha-git-backup
```

### Step 4: Run Auto-Configuration Script
```bash
# Make script executable
chmod +x ~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh

# Run configuration
~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh
```

**Note**: Script will check if LM Studio is running before proceeding.

### Step 5: Start LM Studio Server
1. Open LM Studio on Windows
2. Navigate to "Server" tab
3. Click "Start Server" (default port: 1234)
4. Verify server is running (green indicator)

### Step 6: Run cc-haha
```bash
cd ~/.hermes/hermes-agent/cc-haha-git-backup
bun run
```

## Common Issues & Solutions

### Issue 1: cc-haha directory not found
**Symptom**: Script reports "cc-haha 目录不存在"

**Solution**:
```bash
# Clone repository first
git clone https://github.com/NanmiCoder/cc-haha.git ~/.hermes/hermes-agent/cc-haha-git-backup
```

### Issue 2: LM Studio not running
**Symptom**: Script reports "LM Studio 未运行或无法连接"

**Solution**:
1. Open LM Studio on Windows
2. Start Server (port 1234)
3. Run configuration script again

### Issue 3: WSL GPU not detected
**Symptom**: `nvidia-smi` not found in WSL

**Solution**:
1. Create `.wslconfig` in Windows user directory:
   ```ini
   [wsl2]
   memory=24GB
   processors=16
   gpuAcceleration=direct3d
   
   [gpu]
   direct3d=true
   ```
2. Restart WSL: `wsl --shutdown`
3. Verify: `nvidia-smi`

### Issue 4: Connection refused to LM Studio
**Symptom**: cc-haha cannot connect to local API

**Solution**:
```bash
# Test connection
curl http://localhost:1234/v1/models

# Check if server is running
ps aux | grep lm-studio

# Verify firewall allows port 1234
```

### Issue 5: Session memory loss
**Symptom**: AI "forgets" previous conversation context

**Solutions**:
1. **Use session_search tool**: `session_search(query="topic")`
2. **Check daily summaries**: `cat ~/.hermes/skills/user-preferences/daily-summary-$(date +%Y-%m-%d).md`
3. **Review memory backups**: `/mnt/d/Hermes/Memories/daily-summary-$(date +%Y-%m-%d).md`
4. **Skills auto-load**: chen-xinyu-profile, daily-conversation-summary

## Configuration Files

### cc-haha .env (Auto-generated)
```env
# Local Model Configuration (LM Studio)
BASE_URL=http://localhost:1234/v1
API_KEY=no-key-required
MODEL=qwen3.5:9b

# Token Configuration
MAX_TOKENS=96000

# Additional Settings
REASONING_EFFORT=medium
SERVICE_TIER=normal
```

### Auto-Configure Script Location
```
~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh
```

### Daily Summary Files
```
Skill: ~/.hermes/skills/user-preferences/daily-summary-YYYY-MM-DD.md
Backup: /mnt/d/Hermes/Memories/daily-summary-YYYY-MM-DD.md
```

## Performance Expectations

### Qwen3.5:9b on RTX 5060 Ti (8GB)
- **Inference Speed**: 50-100+ tokens/second
- **VRAM Usage**: ~6GB
- **System RAM**: ~10GB total

### Qwen3.5:4b (if VRAM limited)
- **Inference Speed**: 80-120 tokens/second
- **VRAM Usage**: ~4GB
- **System RAM**: ~6GB total

## Cron Job for Daily Backup
```bash
# Runs daily at 2:00 AM
0 2 * * * ~/.hermes/scripts/create_daily_summary.sh
```

## Quick Reference Commands

```bash
# Check GPU status
nvidia-smi

# Test LM Studio API
curl http://localhost:1234/v1/models

# Run cc-haha
cd ~/.hermes/hermes-agent/cc-haha-git-backup && bun run

# View today's summary
cat ~/.hermes/skills/user-preferences/daily-summary-$(date +%Y-%m-%d).md

# Search session history
session_search(query="local model deployment")

# Check cron jobs
crontab -l | grep daily-summary
```

## Lessons Learned

1. **Verify actual state**: Don't assume previous configuration is still valid - check current environment
2. **Session search is critical**: Use `session_search` to find past context when memory seems lost
3. **Auto-configure script requires prerequisites**: cc-haha must be cloned first, LM Studio must be running
4. **Daily summaries prevent memory loss**: Cron job at 2 AM creates permanent records
5. **Skills persist across sessions**: chen-xinyu-profile and daily-conversation-summary load automatically
6. **LM Studio must be manually started**: Unlike Ollama, LM Studio requires manual server start
7. **WSL GPU configuration needs Windows restart**: `.wslconfig` changes require `wsl --shutdown`