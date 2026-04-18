---
name: max-tokens-configuration-debug
category: mlops
description: Debugging guide for max_tokens configuration issues with local LLM deployments
---

# max_tokens Configuration Debugging

Complete guide for diagnosing and fixing `max_tokens` configuration issues when using local LLMs (LM Studio, Ollama) with Hermes Agent.

## Problem Statement

**Symptoms**:
- Long outputs get truncated
- Configuration shows high value (e.g., 96000) but API uses default
- User reports "配置把自己搞没了"

## Root Cause Analysis

The `max_tokens` value must flow through multiple layers:

```
config.yaml 
  → load_cli_config() 
    → HermesCLI.__init__(self.max_tokens) 
      → AIAgent.__init__(max_tokens=self.max_tokens)
        → API request
```

**Common Failure Points**:
1. Configuration file not read correctly
2. `load_cli_config()` doesn't store `max_tokens` in instance
3. `AIAgent()` constructors don't receive `max_tokens` parameter
4. Environment file doesn't have `MAX_TOKENS` set

## Step-by-Step Verification

### 1. Verify Configuration File

Check that your config file has the correct value:
```bash
grep max_tokens <config_file_path>
```

Expected: `max_tokens: 96000`

### 2. Verify Default Value in cli.py

Check the default value in the CLI code:
```bash
grep -n "max_tokens.*int.*=" cli.py | head -5
```

Expected: Should have `max_tokens: int = 96000`

### 3. Verify AIAgent Instantiations

Find all agent instantiations and check they pass the parameter:
```bash
grep -n "AIAgent(" cli.py
```

**Critical**: Check ALL `AIAgent()` calls have `max_tokens=self.max_tokens`:
- Main conversation agent
- Subagent instances  
- Planner agent

If missing, add the parameter:
```python
AIAgent(..., max_tokens=self.max_tokens)
```

### 4. Verify Environment File

Check the environment file for local model configuration:
```bash
grep MAX_TOKENS <env_file_path>
```

Expected: `MAX_TOKENS=96000`

### 5. Test API Connection

```bash
# Test local model server
curl http://localhost:1234/v1/models

# Test Hermes CLI
hermes --yolo "test max_tokens configuration"
```

## Common Pitfalls

### 1. File Content Shows "***"

**Symptoms**: Output shows `***` for sensitive values

**Reality**: System masks sensitive values in output for security

**Verify**:
```bash
# Use hex dump to bypass masking
xxd <env_file_path> | grep -A1 "MAX_TOKENS"
```

### 2. Port Mismatch

**Symptoms**: Local server on different port than configured

**Solution**:
```bash
export LOCAL_BASE_URL=http://localhost:<port>/v1
./scripts/auto_configure_local_model.sh
```

### 3. Model Name Mismatch

**Symptoms**: Environment file model name doesn't match loaded model

**Verify**:
```bash
curl http://localhost:1234/v1/models | jq '.data[].id'
```

Update environment file MODEL field to match.

### 4. Local Server Not Running

**Symptoms**: Connection refused on port

**Check**:
1. Server tab shows "Running" in LM Studio
2. Model is loaded in Server tab
3. Test: `curl http://localhost:1234/v1/models`

## Resolution Workflow

1. **Identify symptom**: Truncated output vs. connection error
2. **Check config file**: Is `max_tokens` set correctly?
3. **Check cli.py**: Are all `AIAgent()` calls passing `max_tokens`?
4. **Check environment file**: Does `MAX_TOKENS` match config?
5. **Test connection**: Can you reach the local server?
6. **Verify file content**: Use hex dump if masking occurs
7. **Run test**: Execute test command

## Prevention

### Auto-Configuration Script

Use the auto-configuration script to avoid manual errors:

```bash
chmod +x scripts/auto_configure_local_model.sh
./scripts/auto_configure_local_model.sh
```

This script:
- ✅ Checks directory exists
- ✅ Verifies local server is running
- ✅ Backs up old configuration
- ✅ Writes correct configuration
- ✅ Tests API connection
- ✅ Displays usage instructions

### Manual Configuration Template

```env
# Local Model Configuration
BASE_URL=http://localhost:1234/v1
API_KEY=no-key-required
MODEL=model-name
MAX_TOKENS=96000
```

## Related Skills

- `cc-haha`: Full cc-haha setup guide
- `local-llm-deployment`: LM Studio/Ollama installation
- `mlops/inference:llama-cpp`: GGUF model optimization

## Notes

- **Default**: `max_tokens` defaults to 96000 if not specified
- **Persistence**: Configuration changes persist across restarts
- **Multiple Agents**: Hermes uses multiple `AIAgent` instances - all must receive `max_tokens`
- **Local vs Cloud**: Local models use environment files, cloud uses config files

---

**Created**: 2026-04-18  
**Last Updated**: 2026-04-18  
**Author**: 小灵犀 (Hermes Agent)