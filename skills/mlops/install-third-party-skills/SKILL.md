---
name: install-third-party-skills
category: mlops
description: Guide for installing third-party skill packages (like superpowers-zh) into Hermes Agent
---

# Installing Third-Party Skills into Hermes Agent

This skill covers the process of installing external skill packages (like `superpowers-zh`) into Hermes Agent's skills directory.

## Overview

Hermes Agent supports third-party skill packages that extend its capabilities. These packages typically:
- Provide additional skills/workflows
- Are distributed as GitHub repositories
- Install by copying skill directories to `~/.hermes/skills/`

## Common Third-Party Skill Packages

| Package | Description | Stars | Use Case |
|---------|-------------|-------|----------|
| **superpowers-zh** | AI 编程超能力 · 中文增强版 | 1k+ | 20 Chinese-enhanced skills for systematic AI programming workflows |
| **obra/superpowers** | Original English version | 116k+ | 14 core skills for AI programming best practices |

## Installation Process

### Step 1: Find the Package

Search GitHub for relevant packages:

```bash
# Search for specific tool
https://github.com/search?q=superpower+ai+agent&type=repositories

# Search for Claude Code extensions
https://github.com/search?q=claudecode+superpower&type=repositories
```

**Recommended criteria:**
- ✅ Recent activity (updated within last 30 days)
- ✅ Good star count (100+ stars indicates community validation)
- ✅ Clear documentation (README.md with installation instructions)
- ✅ Compatible with your tool (check supported tools list)

### Step 2: Clone the Repository

```bash
cd ~/.hermes/hermes-agent
git clone https://github.com/<owner>/<repo>.git
```

**Example:**
```bash
cd ~/.hermes/hermes-agent
git clone https://github.com/jnMetaCode/superpowers-zh.git
```

### Step 3: Copy Skills to Hermes Directory

```bash
cp -r <repo>/skills/* ~/.hermes/skills/
```

**Example:**
```bash
cp -r superpowers-zh/skills/* ~/.hermes/skills/
```

### Step 4: Verify Installation

```bash
# List installed skills
ls -la ~/.hermes/skills/

# Count total skills
ls -la ~/.hermes/skills/ | wc -l

# Check specific skill
cat ~/.hermes/skills/<skill-name>/SKILL.md | head -20
```

### Step 5: Test Usage

```bash
# View all available skills
/hermes skills

# Test a specific skill
"帮我用 brainstorming 技能分析这个需求..."
```

## Package Structure

A typical third-party skill package contains:

```
<repo>/
├── README.md                 # Installation and usage instructions
├── skills/                   # Skills directory
│   ├── brainstorming/
│   │   └── SKILL.md         # Skill definition
│   ├── writing-plans/
│   │   └── SKILL.md
│   └── ... (multiple skills)
├── docs/                     # Additional documentation
├── tests/                    # Test suite
└── package.json              # Package metadata (if npm-based)
```

## Verification Checklist

- [ ] Repository cloned successfully
- [ ] Skills copied to `~/.hermes/skills/`
- [ ] All skill directories present (check count matches README)
- [ ] Each skill has `SKILL.md` file
- [ ] Skills appear in `/hermes skills` list
- [ ] At least one skill tested successfully

## Troubleshooting

### Permission Denied

**Symptoms**: `cp: cannot create directory: Permission denied`

**Solution:**
```bash
# Check current user
whoami

# Check permissions on target directory
ls -la ~/.hermes/skills/

# If needed, fix permissions (use with caution)
chmod -R u+w ~/.hermes/skills/
```

### Missing Skills in List

**Symptoms**: Skills copied but not showing in `/hermes skills`

**Solutions:**
1. Restart Hermes Agent:
   ```bash
   hermes gateway restart
   ```
2. Clear skill cache:
   ```bash
   rm -rf ~/.hermes/cache/skills/*
   ```
3. Verify skill format:
   ```bash
   cat ~/.hermes/skills/<skill-name>/SKILL.md | head -5
   ```
   Should have YAML frontmatter with `name:` and `description:`

### Duplicate Skill Names

**Symptoms**: Some skills not installed due to name conflicts

**Solution:**
```bash
# Check for conflicts
ls ~/.hermes/skills/ | sort

# Option 1: Skip conflicting skills (they're already installed)
# Option 2: Overwrite with new version
cp -r <repo>/skills/<skill-name> ~/.hermes/skills/<skill-name>/
```

## Examples

### Example 1: Installing superpowers-zh

```bash
# 1. Clone
cd ~/.hermes/hermes-agent
git clone https://github.com/jnMetaCode/superpowers-zh.git

# 2. Copy skills
cp -r superpowers-zh/skills/* ~/.hermes/skills/

# 3. Verify
ls ~/.hermes/skills/ | grep -E "brainstorming|writing-plans|test-driven"

# 4. Test
/hermes skills brainstorming
```

**Result**: 20 skills installed (6 Chinese + 14 translated)

### Example 2: Installing from Multiple Sources

```bash
# Install superpowers
git clone https://github.com/jnMetaCode/superpowers-zh.git
cp -r superpowers-zh/skills/* ~/.hermes/skills/

# Install additional skills from another repo
git clone https://github.com/<other-repo>.git
cp -r other-repo/skills/* ~/.hermes/skills/

# Verify total count
ls ~/.hermes/skills/ | wc -l
```

## Best Practices

1. **Backup before overwriting**:
   ```bash
   cp -r ~/.hermes/skills/<skill-name> ~/.hermes/skills/<skill-name>.backup
   ```

2. **Check compatibility**: Ensure the package supports Hermes Agent (check README)

3. **Read documentation**: Some packages require additional configuration

4. **Test incrementally**: Install one package at a time to isolate issues

5. **Keep packages updated**: Periodically check for updates:
   ```bash
   cd ~/.hermes/hermes-agent/<repo>
   git pull
   cp -r skills/* ~/.hermes/skills/
   ```

## Related Skills

- `hermes-agent` - Main Hermes Agent setup and configuration
- `cc-haha` - Local AI agent setup
- `devops/webhook-subscriptions` - Event-driven automation

## When to Use This Skill

✅ Installing a third-party skill package from GitHub
✅ Adding specialized workflows to Hermes Agent
✅ Extending Hermes with community-maintained skills
✅ Updating existing skill packages

❌ Installing Python packages (use `pip` instead)
❌ Installing CLI tools (use `npm` or system package manager)
❌ Installing model files (use HuggingFace or LM Studio)

---

**Created**: 2026-04-18  
**Last Updated**: 2026-04-18  
**Author**: 小灵犀 (Hermes Agent)  
**Tested With**: superpowers-zh v1.0+