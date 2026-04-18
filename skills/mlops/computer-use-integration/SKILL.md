---
name: computer-use-integration
category: mlops
description: Guide for integrating Computer Use capabilities (mouse/keyboard control, GUI automation) into Hermes Agent using local models and MCP protocols.
---

# Computer Use Integration Guide

## Overview
Guide for integrating Computer Use capabilities (mouse/keyboard control, GUI automation) into Hermes Agent using local models and MCP protocols.

## Key Projects

### 1. Agent-S (Primary Choice)
- **Repo**: https://github.com/simular-ai/Agent-S
- **Stars**: 10.8K
- **Features**:
  - Visual recognition + mouse/keyboard control
  - Autonomous task planning
  - Human-like computer interaction
- **Integration Steps**:
  1. Clone repo to user-specified directory
  2. Configure local Qwen3.5 model
  3. Connect to Hermes Agent via MCP
  4. Test basic GUI tasks

### 2. Windows-MCP (Windows Specific)
- **Repo**: https://github.com/CursorTouch/Windows-MCP
- **Stars**: 5.1K
- **Features**:
  - MCP protocol for Windows GUI control
  - Direct mouse/keyboard simulation
  - Visual element detection
- **Integration Steps**:
  1. Install MCP server via pip
  2. Configure permissions in Windows
  3. Connect to cc-haha via /mcp command
  4. Test with simple GUI automation

### 3. FARA-7B (Specialized Model)
- **Repo**: https://github.com/microsoft/FARA-7B
- **Stars**: 4.9K
- **Features**:
  - Microsoft's Computer Use specialized model
  - 7B parameters (fits on RTX 5060 Ti)
  - Trained specifically for GUI control
- **Integration Steps**:
  1. Download via LM Studio
  2. Quantize to Q4_K_M format
  3. Fine-tune on Hermes tasks
  4. Deploy via LM Studio server

## Integration Workflow

### Step 1: Environment Setup
```bash
# Clone Computer Use project to user-specified directory
git clone https://github.com/simular-ai/Agent-S.git <target_dir>

# Install dependencies
cd <target_dir>
pip install -r requirements.txt

# Configure local model
export LOCAL_MODEL=qwen3.5:9b
export LOCAL_URL=http://localhost:1234/v1
```

### Step 2: MCP Configuration
```yaml
# User config file location
mcp:
  enabled: true
  servers:
    - name: computer-use
      type: agent-s
      url: http://localhost:8080
      permissions:
        - mouse_control
        - keyboard_control
        - screen_capture
```

### Step 3: Hermes Agent Integration
```python
# In run_agent.py or model_tools.py
from mcp_tool import MCPClient

computer_use_client = MCPClient(
    server="computer-use",
    tools=["mouse_move", "mouse_click", "type_text", "screenshot"]
)

# Add to agent toolset
enabled_toolsets.append("computer_use")
```

### Step 4: Testing
```bash
# Test basic GUI control
hermes "打开记事本，输入测试内容，保存文件"

# Verify actions in logs
tail -f ~/.hermes/logs/computer_use.log
```

## Pitfalls & Solutions

### Issue 1: Permission Denied
- **Cause**: Windows UAC blocking automation
- **Fix**: Run Hermes as Administrator or configure Windows Automation API

### Issue 2: Visual Recognition Failures
- **Cause**: Model not trained on specific UI elements
- **Fix**: Fine-tune FARA-7B on target applications

### Issue 3: Latency Issues
- **Cause**: Local model inference delay
- **Fix**: Use Q4_K_M quantization, enable GPU acceleration

### Issue 4: MCP Connection Errors
- **Cause**: Port conflict or server not running
- **Fix**: Check `netstat -an | grep 8080`, restart MCP server

## Future Enhancements

1. **Multi-Monitor Support**: Handle multiple displays
2. **Application-Specific Models**: Fine-tune for Excel, Photoshop, etc.
3. **Voice Control Integration**: Combine with TTS/STT
4. **Safety Layer**: Add confirmation dialogs for destructive actions

## References
- Agent-S: https://github.com/simular-ai/Agent-S
- Windows-MCP: https://github.com/CursorTouch/Windows-MCP
- FARA-7B: https://github.com/microsoft/FARA-7B
- MCP Protocol: https://modelcontextprotocol.io