---
name: cc-haha
category: mlops
description: Complete guide to setting up cc-haha local AI agent with LM Studio/Ollama for computer control
---

# cc-haha Local Model Setup

Complete guide to configuring cc-haha (local Claude Code alternative) to use LM Studio or Ollama for local LLM inference.

## Overview

cc-haha is a local AI agent that can control your computer. This skill covers the setup process to connect it to a local model server (LM Studio/Ollama) instead of using cloud APIs.

## Prerequisites

- **Hardware**: RTX 3060 or better recommended (6GB+ VRAM)
- **Model**: Qwen3.5-9B-Instruct-Q4_K_M (optimal for 8GB VRAM)
- **Runtime**: Bun.js installed (`npm install -g bun`)
- **Location**: `/mnt/d/Hermes/` on Windows or `~/.hermes/` on WSL/Linux

## Setup Steps

### 1. Clone cc-haha Repository

```bash
cd /mnt/d/Hermes  # or your preferred location
git clone https://github.com/NanmiCoder/cc-haha.git cc-haha-git-backup
cd cc-haha-git-backup
bun install
```

### 2. Install LM Studio (Windows)

1. Download from https://lmstudio.ai/
2. Install on Windows
3. Search and download model: `Qwen3.5-9B-Instruct-Q4_K_M` (~6GB)

### 3. Start LM Studio Server

1. Open LM Studio
2. Navigate to "🔧 Server" tab
3. Select your downloaded Qwen3.5 model
4. Click "Start Server"
5. Verify: `Listening on http://localhost:1234`

### 4. Run Auto-Configuration Script

```bash
cd ~/.hermes/hermes-agent
./scripts/auto_configure_local_model.sh
```

**What the script does:**
- ✅ Checks if cc-haha directory exists
- ✅ Verifies LM Studio is running (port 1234)
- ✅ Backs up existing `.env` file
- ✅ Writes new local model configuration
- ✅ Tests API connection
- ✅ Displays usage instructions

### 5. Configure .env Manually (Alternative)

If you prefer manual configuration, edit `cc-haha-git-backup/.env`:

```env
# Local Model Configuration (LM Studio)
BASE_URL=http://localhost:1234/v1
API_KEY=no-key-required
MODEL=qwen3.5:9b
MAX_TOKENS=96000

# Optional: OpenRouter backup
# OPENROUTER_API_KEY=your-key-here
```

### 6. Start cc-haha

```bash
cd ~/.hermes/hermes-agent/cc-haha-git-backup
bun run
```

## Troubleshooting

### LM Studio Not Responding

**Symptoms**: Script reports "LM Studio 未运行或无法连接"

**Solutions**:
1. Verify Server tab shows "Running" in LM Studio
2. Check port: default is 1234, may be different
3. Test manually: `curl http://localhost:1234/v1/models`
4. Firewall may block localhost (rare)

### max_tokens Configuration Not Applied

**Symptoms**: Long outputs get truncated, config.yaml shows 96000 but API uses default

**Root Cause**: `max_tokens` must be explicitly passed from `cli.py` to all `AIAgent()` instances

**Verification Steps**:
1. Check `config.yaml` has `max_tokens: 96000`
2. Verify `cli.py` has `max_tokens` parameter in `AIAgent()` constructors
3. Find all `AIAgent()` instantiations and confirm `max_tokens` is passed
4. Test: Run `hermes --yolo "测试一下 max_tokens 是否生效"`

**Common Pitfall**: Config file exists but code doesn't pass value to agent instances

### GPU Not Working in WSL

**Symptoms**: `nvidia-smi` shows no devices in WSL

**Solutions**:
1. Create `~/.wslconfig` in Windows user directory:
   ```ini
   [wsl2]
   gpuAcceleration=direct3d
   ```
2. Run `wsl --shutdown` in Windows PowerShell
3. **Restart Windows** (required for GPU drivers)
4. Verify: `nvidia-smi` in WSL

### Bun Not Found

**Symptoms**: `command not found: bun`

**Solutions**:
```bash
npm install -g bun
bun --version  # verify installation
```

## Customization

### Change Port

If LM Studio runs on different port (e.g., 1235):

```bash
export LOCAL_BASE_URL=http://localhost:1235/v1
./scripts/auto_configure_local_model.sh
```

### Use Different Model

Update `.env` MODEL field:

```env
MODEL=your-model-name  # must match LM Studio model name
```

To find available models:
```bash
curl http://localhost:1234/v1/models
```

### Increase Token Limit

For longer responses:

```env
MAX_TOKENS=128000  # or higher if model supports it
```

## Verification

### Test Connection

```bash
curl -s http://localhost:1234/v1/models | jq
```

Expected response:
```json
{
  "data": [
    {
      "id": "qwen3.5:9b",
      "object": "model",
      "owned_by": "user"
    }
  ]
}
```

### Test cc-haha

```bash
cd cc-haha-git-backup
bun run --help
```

Should show CLI options without API errors.

## Integration with Hermes Agent

Once cc-haha is running locally, you can:

1. **Use as subagent**: Delegate computer control tasks
2. **Hybrid approach**: Hermes CLI for planning, cc-haha for execution
3. **Parallel tasks**: Run both simultaneously for different workloads

## Files Reference

| File | Path | Purpose |
|------|------|---------|
| Config Script | `~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh` | Auto-configuration |
| Environment | `~/.hermes/hermes-agent/cc-haha-git-backup/.env` | API/model settings |
| Main Entry | `~/.hermes/hermes-agent/cc-haha-git-backup/bin/claude-haha` | Bash wrapper |
| Bun Entry | `~/.hermes/hermes-agent/cc-haha-git-backup/bun run` | Direct execution |

## Related Skills

- `local-llm-deployment` - LM Studio/Ollama setup
- `mlops/inference:llama-cpp` - GGUF model optimization
- `mlops/cloud:modal` - GPU cloud alternatives
- `mlops:install-third-party-skills` - Installing third-party skill packages (like superpowers-zh)

## Notes

- **Memory Usage**: Qwen3.5-9B-Q4_K_M uses ~6GB VRAM + ~4GB RAM
- **Performance**: Expect 15-30 tokens/sec on RTX 5060 Ti
- **Persistence**: `.env` file persists across restarts
- **Backup**: Script automatically backs up old `.env` with timestamp

---

**Created**: 2026-04-17  
**Last Updated**: 2026-04-17  
**Author**: 小灵犀 (Hermes Agent)
