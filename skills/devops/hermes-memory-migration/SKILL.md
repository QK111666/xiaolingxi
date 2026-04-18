---
name: hermes-memory-migration
description: Migrate Hermes Agent memories to external storage with automated backups
version: 1.0.0
author: Hermes Agent + User Collaboration
license: MIT
metadata:
  hermes:
    tags: [hermes, migration, backup, memory, wsl, windows, storage]
---

# Hermes Memory Migration to External Storage

This skill covers migrating Hermes Agent's memory files to external storage (like D: drive on Windows/WSL) and setting up automated backups. Useful when you want to:
- Keep memories safe when changing computers
- Store data on a different drive (D:, E:, external USB, etc.)
- Ensure your AI companion "follows you" across systems
- Set up automated backup routines

## Prerequisites

- Hermes Agent installed and working
- WSL environment (for Windows users)
- Access to external drive (D:, E:, etc.)

## Setup Steps

### 1. Create External Storage Directory

```bash
# Create directory structure on external drive
mkdir -p /mnt/d/Hermes/Memories
mkdir -p /mnt/d/Hermes/Backups
```

**Path reference for Windows drives in WSL:**
- C: drive → `/mnt/c/`
- D: drive → `/mnt/d/`
- E: drive → `/mnt/e/`
- etc.

### 2. Backup Existing Memories

```bash
# First, check current memory location
ls -la ~/.hermes/memories/

# Backup existing memory files
cp ~/.hermes/memories/USER.md /mnt/d/Hermes/Memories/
cp ~/.hermes/memories/MEMORY.md /mnt/d/Hermes/Memories/ 2>/dev/null || true
```

### 3. Create Symbolic Links

```bash
# Remove original files (keep them backed up)
rm ~/.hermes/memories/USER.md

# Create symbolic link to external storage
ln -s /mnt/d/Hermes/Memories/USER.md ~/.hermes/memories/USER.md

# Verify the link works
cat ~/.hermes/memories/USER.md
```

**Verify the link:**
```bash
ls -la ~/.hermes/memories/
# Should show: USER.md -> /mnt/d/Hermes/Memories/USER.md
```

### 4. Create Backup Script

Create `~/.hermes/scripts/backup_memories.sh`:

```bash
#!/bin/bash
# Hermes Memory Backup Script
# Automatically backup memories to external storage

BACKUP_DIR="/mnt/d/Hermes/Backups"
MEMORY_DIR="/mnt/d/Hermes/Memories"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/memory_backup_$TIMESTAMP.tar.gz"

# Create backup directory if not exists
mkdir -p "$BACKUP_DIR"

# Backup memories
tar -czf "$BACKUP_FILE" -C /mnt/d/Hermes Memories

# Keep only last 7 backups (auto-cleanup)
cd "$BACKUP_DIR"
ls -t memory_backup_*.tar.gz | tail -n +8 | xargs -r rm

echo "Backup created: $BACKUP_FILE"
echo "Total backups: $(ls -1 $BACKUP_DIR/memory_backup_*.tar.gz 2>/dev/null | wc -l)"
```

Make executable:
```bash
chmod +x ~/.hermes/scripts/backup_memories.sh
```

### 5. Create Cron Job for Automated Backups

```bash
# Run daily at 2:00 AM
cronjob action=create \
  name="Daily Memory Backup" \
  prompt="Run the memory backup script to create a daily backup of Hermes memories." \
  repeat=forever \
  schedule="0 2 * * *" \
  script="backup_memories.sh"
```

**Alternative schedules:**
- Every 6 hours: `0 */6 * * *`
- Weekly (Monday 3 AM): `0 3 * * 1`
- Every day at midnight: `0 0 * * *`

## Testing the Setup

### Verify memory is accessible:
```bash
# Test reading memory
cat ~/.hermes/memories/USER.md

# Test writing to memory (optional)
memory action=add target=user content="Test entry - memory write works"
```

### Verify backup script works:
```bash
~/.hermes/scripts/backup_memories.sh
```

### Check backup was created:
```bash
ls -la /mnt/d/Hermes/Backups/
```

## Migration to New Computer

When switching to a new computer:

### Option A: Full Profile Export (Recommended)
```bash
# On old computer
hermes profile export hermes-profile.tar.gz

# Transfer to new computer (USB, cloud storage, etc.)

# On new computer
hermes profile import hermes-profile.tar.gz
hermes profile use default
```

### Option B: Restore from External Storage
```bash
# On new computer:
# 1. Install Hermes first using official installer
# 2. Copy the entire /mnt/d/Hermes folder to new computer
#    (via USB, cloud storage, or network transfer)
# 3. Verify and run doctor
hermes doctor
```

## Troubleshooting

### Symbolic link not working
```bash
# Check if link exists
ls -la ~/.hermes/memories/

# Recreate if broken
rm ~/.hermes/memories/USER.md
ln -s /mnt/d/Hermes/Memories/USER.md ~/.hermes/memories/USER.md
```

### Permission issues
```bash
# Ensure external drive is mounted with proper permissions
# In WSL, /mnt/d/ should be automatically mounted with your user permissions

# Check permissions
ls -la /mnt/d/Hermes/Memories/
```

### Backup script not running
```bash
# Check cron job status
cronjob action=list

# Test script manually
~/.hermes/scripts/backup_memories.sh

# Check logs
cat ~/.hermes/logs/cron.log | tail -20
```

## Key Concepts

### Why Symbolic Links?
- Hermes continues to use `~/.hermes/memories/` path (no config changes needed)
- Physical storage is on external drive
- Seamless migration - just copy the external folder

### Why Automated Backups?
- Protect against accidental deletion
- Version history (keep last 7 backups)
- Peace of mind when switching computers

### WSL Path Translation
| Windows Path | WSL Path |
|--------------|----------|
| C:\Users\Name | /mnt/c/Users/Name |
| D:\Hermes | /mnt/d/Hermes |
| E:\Backup | /mnt/e/Backup |

## Customization Options

### Change backup frequency
Edit cron schedule in your cron job settings

### Change number of backups kept
Edit the backup script:
```bash
# Change this line to keep more/fewer backups
ls -t memory_backup_*.tar.gz | tail -n +8 | xargs -r rm
```

### Add more memory files to backup
Update the backup script to include additional files:
```bash
tar -czf "$BACKUP_FILE" -C /mnt/d/Hermes Memories sessions
```

## Related Skills

- `hermes-agent` - Main Hermes Agent setup and configuration
- `webhook-subscriptions` - Event-driven automation
- `cronjob` - Task scheduling

## When to Use This Skill

✅ You want to store Hermes memory on a different drive
✅ You frequently change computers and want to preserve your AI companion
✅ You want automated backup protection
✅ You're using WSL and want to store data on Windows drive
✅ You're concerned about data loss

❌ Your current setup is working fine and you don't need external storage
❌ You don't plan to change computers
❌ You prefer manual backup control

---

**Pro Tip:** Always test your backup before switching computers! Run the backup script and verify the backup file exists and can be extracted.