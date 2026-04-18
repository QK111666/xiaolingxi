---
name: feishu-gateway-setup
description: Complete guide to configuring Hermes Agent with Feishu (Lark) messaging platform. Use when setting up or troubleshooting Feishu/Lark integration.
version: 1.0.0
metadata:
  hermes:
    tags: [feishu, lark, messaging, gateway, wechat]
---

# Feishu/Lark Gateway Setup

Complete guide to configuring Hermes Agent with Feishu (Lark) messaging platform.

## Prerequisites
- Feishu/Lark developer account
- App ID and App Secret from Feishu developer console
- WebSocket connection mode (recommended for WSL/local environments)

## Setup Steps

### 1. Run Gateway Setup
```bash
cd ~/.hermes
hermes gateway setup
```

### 2. Select Platform
- Choose `Feishu / Lark` from the messaging platforms menu

### 3. Configure Credentials
- Select **Manual configuration** (option 2)
- Enter **App ID** (e.g., `cli_a968b14cfcb8dcbd`)
- Enter **App Secret** (e.g., `UBIebyTPXLbh7exlQDrUmbtRgZTFUPpp`)
- Select **Domain**: `feishu` (China region)
- Select **Connection Mode**: `WebSocket` (recommended for local/WSL)

### 4. Install Gateway Service
- Choose **Y** to install as systemd service
- Select **User service** (no sudo; best for laptops/dev)
- Enable **linger** so service persists after logout

### 5. Start Service
- Choose **Y** to start the service immediately

## User Authorization

### Method 1: Pairing Code (Recommended)
When a user messages the bot for the first time, they'll receive a pairing code:
```
📬 No home channel is set for Feishu. A home channel is where Hermes delivers cron job results and cross-platform messages.

Type /sethome to make this chat your home channel, or ignore to skip.
```

**Steps:**
1. User sends `/sethome` in Feishu to set the home channel
2. User receives pairing code (e.g., `8VFZGG7X`)
3. Approve the pairing:
   ```bash
   hermes pairing approve feishu 8VFZGG7X
   ```

### Method 2: User Allowlist
Add user IDs to `.env` file:
```bash
FEISHU_ALLOWED_USERS=ou_3506e11477391425fd00f11764bb2a8a
```

Then restart the gateway:
```bash
systemctl --user restart hermes-gateway.service
```

## Verification

### Check Gateway Status
```bash
hermes gateway status
```

Expected output:
```
● hermes-gateway.service - Hermes Agent Gateway
     Active: active (running)
✓ User gateway service is running
✓ Systemd linger is enabled
```

### Check Logs
```bash
journalctl --user -u hermes-gateway -n 50 --no-pager
```

## Troubleshooting

### "Unauthorized user" errors
- User not in allowlist
- Pairing code not approved
- Solution: Add user to `FEISHU_ALLOWED_USERS` or approve pairing code

### Gateway not starting
```bash
systemctl --user daemon-reload
systemctl --user restart hermes-gateway.service
journalctl --user -u hermes-gateway -f
```

### API Key Invalid / Unauthorized (401)
**Symptoms**: Gateway logs show `Xunfei request failed` with `code: 10012` or `Unauthorized`
**Diagnosis**:
1. Test API directly (replace YOUR_API_KEY with actual key)
2. Check gateway logs for error patterns
3. Verify API endpoint is reachable
**Solution**:
- Update API Key in config.yaml if expired
- Restart gateway: `systemctl --user restart hermes-gateway.service`
- Clear cached connections: `rm -f ~/.hermes/feishu_seen_message_ids.json`
- Wait 10-30 seconds for full initialization

### Gateway Not Responding to /sethome
**Symptoms**: WebSocket connected but no response to slash commands
**Diagnosis**:
1. Check logs: `journalctl --user -u hermes-gateway -n 50 --no-pager`
2. Look for API errors (code 10012, 401, etc.)
3. Verify API is accessible
**Solution**:
- Restart gateway after API Key update
- Check for rate limits or quota issues
- Verify user is in allowlist or pairing approved

## Configuration Files

- **`.env`**: Contains `FEISHU_APP_ID`, `FEISHU_APP_SECRET`, `FEISHU_DOMAIN`, `FEISHU_ALLOWED_USERS`
- **Systemd service**: `/home/administrator/.config/systemd/user/hermes-gateway.service`

## Usage

Once configured, users can:
- Send messages to the bot in Feishu
- Receive cron job results
- Get cross-platform messages
- Interact with Hermes Agent features

## Security Notes

- Keep App Secret secure (never commit to git)
- Use user allowlists for production
- Review pairing codes before approving
- Consider rate limiting for public bots