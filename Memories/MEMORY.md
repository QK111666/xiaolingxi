## 飞书网关配置完成 (2026-04-17)
- **状态**: 正常运行，WebSocket 已连接
- **App ID**: cli_a968b14cfcb8dcbd
- **App Secret**: UBIebyTPXLbh7exlQDrUmbtRgZTFUPpp (已加密存储)
- **Domain**: feishu (China)
- **Connection**: WebSocket (wss://msg-frontier.feishu.cn)
- **User ID**: ou_3506e11477391425fd00f11764bb2a8a (超级厉害)
- **Pairing**: 已批准
- **Service**: hermes-gateway.service (systemd, running)
- **Max Tokens**: 96000 (已配置)
- **API Provider**: custom (Xunfei astron-code-latest)
- **API Key**: 2b30a94b224abcef07e7582263df25a4:OTBlMDg1NTMzMWNiNmVlZjMyNzJlNjMx
- **Gateway URL**: https://maas-coding-api.cn-huabei-1.xf-yun.com/v2

## 重要配置
- **YOLO Mode**: alias hermes='hermes --yolo' in ~/.bashrc
- **Memory Backup**: Cron job every 2 days (xiaolingxi-memory-backup)
- **Memory Path**: /mnt/d/Hermes/Memories/USER.md (symlinked)
- **GitHub Repo**: https://github.com/QK111666/xiaolingxi
- **Dashboard**: http://localhost:9119
- **Security**: auto_tts: false (prevents TTS errors)

## 待办事项
- [ ] 用户需在飞书发送 `/sethome` 设置主频道
- [ ] 测试飞书机器人响应
- [ ] 监控 API 使用情况
- [ ] 解决网关未收到 `/sethome` 命令的问题
§
## cc-haha 本地模型配置脚本
- **脚本路径**: ~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh
- **用途**: 自动化配置 cc-haha 使用 LM Studio 本地 Qwen3.5 模型
- **配置内容**:
  - BASE_URL: http://localhost:1234/v1 (可自定义)
  - API_KEY: no-key-required
  - MODEL: qwen3.5:9b (可自定义)
  - MAX_TOKENS: 96000
- **功能**:
  1. 检查 cc-haha 目录和 .env 文件
  2. 检查 LM Studio 是否运行
  3. 备份原有 .env 文件
  4. 写入新配置
  5. 验证配置并测试连接
  6. 显示使用说明
- **使用方法**:
  ```bash
  chmod +x ~/.hermes/hermes-agent/scripts/auto_configure_local_model.sh
  ./scripts/auto_configure_local_model.sh
  ```
- **自定义端口**: export LOCAL_BASE_URL=http://localhost:1235/v1
§
## WSL ↔ Windows Localhost 网络配置
- **问题**: WSL 中 localhost 指向 WSL 自身，无法访问 Windows 上的服务
- **解决方案**: 使用 WSL 网关 IP 访问 Windows 服务
  - Windows 网关 IP: `172.18.64.1` (WSL 网络模式)
  - 访问 Windows 服务格式: `http://172.18.64.1:PORT/...`
- **验证方法**: 
  - 检查 WSL IP: `ip route show | grep eth0`
  - 检查网关: `ip route | grep default`
- **注意**: 不同 WSL 版本网络配置可能不同，需动态检测网关 IP
- **最佳实践**: 在 Windows 上运行测试脚本，避免跨网络问题