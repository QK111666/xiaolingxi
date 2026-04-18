---
name: local-model-setup
category: devops
description: Complete guide for setting up local LLM inference with LM Studio and configuring cc-haha to use local models.
---

# Local Model Setup Guide

## Overview
Step-by-step guide for deploying local LLMs using LM Studio and integrating with cc-haha for autonomous computer control.

## Prerequisites

### Hardware Requirements
- **GPU**: NVIDIA RTX 5060 Ti (8GB VRAM) or better
- **RAM**: 32GB system memory
- **Storage**: 10GB free space for models
- **OS**: Windows 11 with WSL2

### Software Requirements
- **LM Studio**: https://lmstudio.ai/ (Windows version)
- **Python 3.11+**: For cc-haha dependencies
- **Bun**: JavaScript runtime (bun.sh)
- **Git**: For cloning repositories

## Step 1: Install LM Studio

### Download & Install
1. Visit https://lmstudio.ai/
2. Download Windows installer
3. Run installer and follow wizard
4. Verify installation: `lmstudio --version`

### Configure LM Studio
1. Open LM Studio application
2. Go to Settings → Server
3. Set default port: `1234`
4. Enable "Allow remote connections" (optional)

## Step 2: Download Qwen3.5 Model

### Model Selection
- **Recommended**: `Qwen3.5-9B-Instruct-Q4_K_M`
- **Size**: ~6GB VRAM
- **Performance**: Optimal for RTX 5060 Ti
- **Alternative**: `Qwen3.5-4B-Instruct-Q4_K_M` (faster, less capable)

### Download Steps
1. Open LM Studio
2. Click search icon (🔍)
3. Search: `Qwen3.5-9B-Instruct-Q4_K_M`
4. Click download icon on right
5. Wait for download to complete (~10-15 minutes)

## Step 3: Start LM Studio Server

### Launch Server
1. Click "Server" tab (left sidebar)
2. Select downloaded Qwen3.5 model
3. Click "Start Server" button
4. Wait for "Listening on http://localhost:1234" message

### Verify Server
```bash
# Test connection
curl http://localhost:1234/v1/models

# Expected response:
# {"object":"list","data":[{"id":"qwen3.5:9b","object":"model","owned_by":"lm-studio"}]}
```

## Step 4: Configure cc-haha

### Create Configuration Script
```bash
# Create auto-configure script
cat > ~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh << 'EOF'
#!/bin/bash
# Auto-configure cc-haha for local Qwen3.5 model

echo "🚀 Configuring cc-haha for local model..."

# Check if cc-haha exists
if [ ! -d "cc-haha-git-backup" ]; then
    echo "❌ cc-haha directory not found"
    exit 1
fi

cd cc-haha-git-backup

# Check if LM Studio is running
if ! curl -s http://localhost:1234/v1/models > /dev/null 2>&1; then
    echo "⚠️  LM Studio not running. Please start server first."
    exit 1
fi

# Backup old .env
cp .env .env.backup.$(date +%Y%m%d_%H%M%S)

# Write new configuration (user to verify before running)
echo "📝 Configuration will be written to .env file"
echo "BASE_URL=http://localhost:1234/v1"
echo "API_KEY=no-key-required"
echo "MODEL=qwen3.5:9b"
echo "MAX_TOKENS=96000"
echo "DEBUG=true"
echo ""
echo "✅ Configuration ready. Run 'bun run' to start."
EOF

chmod +x scripts/auto_configure_local_model.sh
```

### Run Configuration
```bash
cd ~/.hermes/hermes-agent
./scripts/auto_configure_local_model.sh
```

## Step 5: Test Integration

### Basic Test
```bash
cd cc-haha-git-backup
bun run
```

### Test Commands
```
"打开记事本，输入测试"
"打开浏览器，访问 google.com"
"截图并保存"
```

### Verify Logs
```bash
# Check cc-haha logs
tail -f cc-haha-git-backup/logs/*.log

# Check LM Studio logs
# View in LM Studio application window
```

## Troubleshooting

### Issue 1: Connection Refused
**Symptoms**: `ECONNREFUSED` error
**Fix**:
1. Verify LM Studio server is running
2. Check port 1234 is not blocked
3. Try: `curl http://localhost:1234/v1/models`

### Issue 2: Model Not Found
**Symptoms**: `404 Not Found`
**Fix**:
1. Verify model name in .env matches LM Studio
2. Check model loaded in LM Studio Server tab
3. Restart LM Studio server

### Issue 3: GPU Not Using
**Symptoms**: Slow inference
**Fix**:
1. Enable GPU in LM Studio Settings
2. Verify CUDA drivers installed
3. Check: `nvidia-smi` in WSL

### Issue 4: Permission Denied
**Symptoms**: Cannot execute commands
**Fix**:
1. Run Hermes as Administrator
2. Configure Windows Automation API
3. Grant permissions in Windows Security

## Advanced Configuration

### Custom Port
```bash
export LOCAL_BASE_URL=http://localhost:1235/v1
./scripts/auto_configure_local_model.sh
```

### Different Model
```bash
# Edit .env manually
sed -i 's/qwen3.5:9b/qwen3.5:4b/' .env
```

### Debug Mode
```bash
export DEBUG=true
bun run
```

## Performance Optimization

### Quantization Levels
- **Q4_K_M**: Recommended (best balance)
- **Q5_K_M**: Slightly better quality, more VRAM
- **Q3_K_S**: Faster, less VRAM, lower quality

### VRAM Management
```bash
# Check VRAM usage
nvidia-smi

# Optimize batch size in LM Studio
# Settings → GPU → Max Batch Size: 2048
```

## References
- LM Studio: https://lmstudio.ai/
- Qwen3.5 Models: https://huggingface.co/Qwen
- cc-haha: https://github.com/NanmiCoder/cc-haha
- MCP Protocol: https://modelcontextprotocol.io