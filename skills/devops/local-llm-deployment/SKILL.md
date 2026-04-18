---
name: local-llm-deployment
category: devops
description: Guide to deploying local LLMs (Qwen3.5, etc.) using LM Studio and Ollama for offline AI inference
---

# Local LLM Deployment with LM Studio and Ollama

## Overview
Guide to deploying local LLMs (Qwen3.5, etc.) using LM Studio and Ollama for offline AI inference without API costs.

## Prerequisites
- **Windows OS** (for LM Studio) or **WSL/Linux** (for Ollama)
- **RAM**: 
  - 4B models: ≥8GB RAM
  - 9B models: ≥16GB RAM (recommended)
  - 27B models: ≥32GB RAM
  - 35B+ models: ≥64GB RAM
- **Disk Space**: 5-100GB depending on model size
- **GPU**: Optional (CPU inference works but slower)

## Method 1: LM Studio (Windows GUI - Recommended for Beginners)

### Installation Steps
1. **Download LM Studio**
   - Visit: https://lmstudio.ai/
   - Download Windows version
   - Install and launch

2. **Search and Download Model**
   - Open LM Studio
   - Search for model: `qwen3.5`
   - Choose appropriate size based on RAM:
     - **4B**: ~3.4GB (needs ~5GB RAM) - Best for 16GB systems
     - **9B**: ~6.6GB (needs ~10GB RAM) - Best for 32GB systems
     - **27B**: ~17GB (needs ~24GB RAM) - Requires 32GB+ RAM
   - Download **Q4_K_M** quantized version (best balance of speed/quality)

3. **Start Local API Server**
   - Go to "Server" tab (🔌 icon)
   - Select downloaded model
   - Click "Start Server"
   - Note the address: `http://localhost:1234`

4. **Configure cc-haha to Use Local Model**
   - Edit `.env` file in cc-haha directory
   - Set:
     ```
     BASE_URL=http://localhost:1234/v1
     API_KEY=any-key  # Not required for local
     MODEL=qwen3.5
     ```

### Model Size Recommendations by RAM
| RAM | Recommended Model | Alternative |
|-----|------------------|-------------|
| 16GB | Qwen3.5:4b | Qwen3.5:2b |
| 32GB | Qwen3.5:9b | Qwen3.5:27b |
| 64GB+ | Qwen3.5:27b | Qwen3.5:35b |

## Method 2: Ollama (WSL/Linux CLI)

### Installation
```bash
# Install Ollama - download installer from https://ollama.com/download/linux
# Or use package manager:
# Ubuntu/Debian: sudo apt install ollama
# Fedora: sudo dnf install ollama
```

### Run Qwen3.5 Model
```bash
# Pull and run Qwen3.5 model
ollama pull qwen3.5:9b  # or qwen3.5:4b, qwen3.5:27b
ollama run qwen3.5:9b
```

### Start Ollama Server
```bash
# Ollama runs server by default on port 11434
# Configure cc-haha:
BASE_URL=http://localhost:11434/api
MODEL=qwen3.5
```

## WSL GPU Configuration (Optional)

### Enable GPU Direct3D in Windows
1. Create/edit `C:\Users\<YourUsername>\.wslconfig`:
   ```ini
   [wsl2]
   memory=24GB
   processors=16
   swap=8GB
   
   [gpu]
   direct3d=true
   ```

2. Restart WSL:
   ```bash
   wsl --shutdown
   ```

3. Verify GPU access:
   ```bash
   nvidia-smi
   ```

## Troubleshooting

### Model Not Loading
- Check RAM availability: `free -h` (Linux) or Task Manager (Windows)
- Try smaller quantized version (Q4_K_M instead of Q8_0)

### Slow Inference
- CPU-only inference: 5-15 tokens/second (acceptable)
- GPU acceleration: 50-100+ tokens/second
- Close other applications to free RAM

### Connection Refused
- Ensure server is running in LM Studio/Ollama
- Check firewall settings
- Verify port (1234 for LM Studio, 11434 for Ollama)

## Performance Expectations

| Model | CPU Speed | GPU Speed | Quality |
|-------|-----------|-----------|---------|
| 4B | 10-20 t/s | 50-80 t/s | Good |
| 9B | 5-15 t/s | 30-60 t/s | Very Good |
| 27B | 2-8 t/s | 15-40 t/s | Excellent |

## Integration with Hermes Agent

### For cc-haha
```env
# .env file
BASE_URL=http://localhost:1234/v1
API_KEY=local
MODEL=qwen3.5
MAX_TOKENS=96000
```

### For Hermes CLI
```yaml
# config.yaml
model:
  default: "qwen3.5"
  base_url: "http://localhost:1234/v1"
  provider: "custom"
agent:
  max_tokens: 96000
```

## Cost Savings
- **Free**: No API costs
- **Privacy**: All data stays local
- **Unlimited**: No token limits
- **Offline**: Works without internet

## Best Practices
1. Start with 4B or 9B models for best performance/quality balance
2. Use Q4_K_M quantization (best speed/quality tradeoff)
3. Close other apps when running large models
4. Monitor RAM usage during inference
5. Keep model files on fast SSD for quicker loading
