#!/bin/bash
# WSL 版 LM Studio 连接测试

echo "╔════════════════════════════════════════════════════════╗"
echo "║   LM Studio 连接测试 (WSL)                             ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

echo "📋 配置:"
echo "  URL: http://172.18.64.1:1234/v1  (Windows 网关)"
echo "  Model: qwen3.5:9b"
echo ""

echo "📡 测试 API 连接..."
echo ""

# 测试 API 连接
RESPONSE=$(timeout 10 curl -s http://172.18.64.1:1234/v1/models 2>&1)

if echo "$RESPONSE" | grep -q "data:"; then
    echo "✅ API 连接成功！"
    echo ""
    echo "📦 可用模型:"
    echo "$RESPONSE" | python3 -m json.tool 2>/dev/null | head -30
    echo ""
    echo "🎉 LM Studio 运行正常！"
else
    echo "❌ API 连接失败"
    echo ""
    echo "📋 响应内容:"
    echo "$RESPONSE"
    echo ""
    echo "💡 可能的原因:"
    echo "  1. WSL 无法访问 Windows 网络 (网络模式问题)"
    echo "  2. LM Studio Local Server 未启动"
    echo "  3. 防火墙阻止连接"
    echo ""
    echo "🔧 解决方案:"
    echo "  方案 1: 在 Windows PowerShell 中运行测试"
    echo "    curl http://localhost:1234/v1/models"
    echo ""
    echo "  方案 2: 检查 WSL 网络设置"
    echo "    在 Windows 运行：wsl --network"
    echo ""
fi
