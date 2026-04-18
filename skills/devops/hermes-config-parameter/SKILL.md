---
name: hermes-config-parameter
description: Configure Hermes Agent parameters by modifying cli.py and config.yaml
version: 1.0.0
author: Hermes Agent + User Collaboration
license: MIT
metadata:
  hermes:
    tags: [hermes, configuration, parameters, cli.py, config.yaml, max_tokens]
---

# Configuring Hermes Agent Parameters

This skill covers how to configure Hermes Agent parameters by modifying both `cli.py` and `config.yaml`.

## Overview

Hermes Agent uses a multi-layer configuration system:
1. **Default values** in `cli.py`'s `load_cli_config()` function
2. **CLI class initialization** in `HermesCLI.__init__()`
3. **Agent instantiation** in `AIAgent()` calls
4. **User configuration** in `config.yaml`

## Pattern for Adding New Parameters

### Step 1: Add Default in `load_cli_config()`
Locate the `defaults` dictionary in `load_cli_config()` (around line 214-310) and add your parameter:

```python
"agent": {
    "max_turns": 90,
    "max_tokens": 96000,  # Your new parameter
    # ... other settings
}
```

### Step 2: Add Parameter to `HermesCLI.__init__()`
Add the parameter to the method signature (around line 1585-1598):

```python
def __init__(
    self,
    model: str = None,
    max_tokens: int = None,  # Your new parameter
    # ... other parameters
):
```

### Step 3: Update Docstring
Add documentation for the parameter in the docstring (around line 1602-1613):

```python
"""
Args:
    model: Model to use...
    max_tokens: Maximum output tokens for a single response (default: 96000)
    # ... other docs
"""
```

### Step 4: Add Initialization Logic
Add priority-based initialization after existing parameters (around line 1704-1726):

```python
# Max tokens priority: CLI arg > config file > default
if max_tokens is not None:  # CLI arg was explicitly set
    self.max_tokens = max_tokens
elif CLI_CONFIG["agent"].get("max_tokens"):
    self.max_tokens = CLI_CONFIG["agent"]["max_tokens"]
elif CLI_CONFIG.get("max_tokens"):  # Backwards compat
    self.max_tokens = CLI_CONFIG["max_tokens"]
else:
    self.max_tokens = 96000  # Default value
```

### Step 5: Pass to All `AIAgent()` Instantiations
Find all `AIAgent(` calls in `cli.py` and add the parameter:

```python
self.agent = AIAgent(
    model=effective_model,
    max_iterations=self.max_turns,
    max_tokens=self.max_tokens,  # Your parameter
    enabled_toolsets=self.enabled_toolsets,
    # ... other parameters
)
```

**Note**: There are typically 3 `AIAgent()` instantiations in `cli.py`:
1. Main agent (around line 2872)
2. Background task agent (around line 5698)
3. /btw command agent (around line 5837)

### Step 6: Update `config.yaml`
Add the parameter to the user configuration file:

```yaml
agent:
  max_turns: 90
  max_tokens: 96000  # Your parameter
  # ... other settings
```

## Common Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `max_turns` | 90 | Maximum tool-calling iterations |
| `max_tokens` | 96000 | Maximum output tokens per response |
| `verbose` | False | Enable verbose logging |
| `streaming` | True | Stream tokens to terminal |

## Testing

After making changes:
1. Restart Hermes: `hermes gateway restart` or restart the dashboard
2. Test with a long query to verify the parameter works
3. Check logs for any configuration errors

## Troubleshooting

- **Parameter not taking effect**: Verify all 5 steps were completed
- **Configuration errors**: Check YAML syntax in `config.yaml`
- **Missing from AIAgent**: Ensure all 3 `AIAgent()` calls were updated
- **Default not applied**: Check that `CLI_CONFIG` is properly loaded

## Real-World Example: Fixing Output Truncation

**Problem**: Long CLI outputs were being truncated because `max_tokens` wasn't being passed from config to `AIAgent`.

**Solution**:
1. Added `max_tokens: 96000` to `load_cli_config()` defaults
2. Added `max_tokens` parameter to `HermesCLI.__init__()`
3. Added initialization logic with priority handling
4. Updated all 3 `AIAgent()` instantiations
5. Added `max_tokens: 96000` to `config.yaml`

**Result**: Long outputs now work without truncation.

## Debugging Pattern: Verify Before Changing

When investigating configuration issues, use this systematic approach:

1. **Search for the relevant code**:
   ```bash
   search_files(pattern="def load_cli_config", path="~/.hermes/hermes-agent", target="content")
   search_files(pattern="AIAgent\(", path="~/.hermes/hermes-agent/cli.py", target="content")
   ```

2. **Read the relevant sections**:
   ```bash
   read_file(path="~/.hermes/hermes-agent/cli.py", offset=192, limit=100)  # load_cli_config
   read_file(path="~/.hermes/hermes-agent/cli.py", offset=1586, limit=200)  # __init__
   read_file(path="~/.hermes/hermes-agent/cli.py", offset=2880, limit=100)  # AIAgent instantiation
   ```

3. **Run verification scripts**:
   ```python
   from cli import load_cli_config, CLI_CONFIG, HermesCLI
   config = load_cli_config()
   print(f"Config max_tokens: {config.get('agent', {}).get('max_tokens')}")
   cli = HermesCLI()
   print(f"HermesCLI max_tokens: {cli.max_tokens}")
   ```

4. **Check the entire chain**:
   - Config file → `load_cli_config()` → `CLI_CONFIG` → `HermesCLI.__init__()` → `AIAgent()`

5. **Document findings**:
   - If working correctly: Update skill with verification pattern
   - If broken: Apply the fix pattern above

This approach prevents unnecessary changes and helps identify if the issue is already resolved.

## Related Skills

- `hermes-agent` - Main Hermes Agent setup and configuration
- `hermes-memory-migration` - Migrate Hermes memories to external storage
- `webhook-subscriptions` - Event-driven automation
- `mlops:install-third-party-skills` - Installing third-party skill packages

## When to Use This Skill

✅ You want to add a new configuration parameter to Hermes Agent
✅ You need to modify existing parameters like `max_tokens`
✅ You're experiencing configuration-related issues
✅ You want to understand Hermes' configuration architecture

❌ You just want to use existing parameters (edit `config.yaml` only)
❌ You're not comfortable editing Python code

## Debugging Configuration Issues

**Important**: Before making code changes, always verify if the issue already exists:

1. **Check if the code is already correct**:
   ```bash
   cd ~/.hermes/hermes-agent
   source venv/bin/activate
   python3 -c "
   from cli import load_cli_config, CLI_CONFIG, HermesCLI
   config = load_cli_config()
   print(f'agent.max_tokens: {config.get(\"agent\", {}).get(\"max_tokens\")}')
   cli = HermesCLI()
   print(f'HermesCLI.max_tokens: {cli.max_tokens}')
   "
   ```

2. **Verify the entire data flow**:
   - Check `load_cli_config()` defaults
   - Check `HermesCLI.__init__()` initialization
   - Check all `AIAgent()` instantiations

3. **Common scenarios**:
   - **Already fixed**: The code may already have the fix in a newer version
   - **Configuration issue**: The parameter exists but `config.yaml` isn't set correctly
   - **Version mismatch**: You're looking at an older version of the code

**Real example**: User reported `max_tokens` not being passed, but investigation showed:
- `load_cli_config()` already had `max_tokens: 96000` (line 254)
- `HermesCLI.__init__()` already initialized it correctly (lines 1716-1726)
- All `AIAgent()` calls already passed the parameter (line 2897)

**Result**: No changes needed - the system was working correctly!

---

**Pro Tip**: Always test your changes with a simple command first before running complex tasks. Use `hermes doctor` to verify the installation is still working correctly.