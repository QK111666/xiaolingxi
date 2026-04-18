#!/bin/bash
# LM Studio 连接诊断脚本

echo "╔════════════════════════════════════════════════════════╗"
echo "║   LM Studio 连接诊断                                   ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# 方法 1: 检查 Windows 网关
echo "🔍 方法 1: 检查 Windows 网关 (172.18.64.1)"
PING_RESULT=$(ping -c 2 -W 2 172.18.64.1 2>&1)
if echo "$PING_RESULT" | grep -q "time="; then
    echo "✅ Windows 网关可达"
else
    echo "❌ Windows 网关不可达"
    echo "   请检查 WSL 网络设置"
fi
echo ""

# 方法 2: 检查端口
echo "🔍 方法 2: 检查端口 1234"
if timeout 5 bash -c "echo > /dev/tcp/172.18.64.1/1234" 2>/dev/null; then
    echo "✅ 端口 1234 开放 (LM Studio Local Server 已启动)"
else
    echo "❌ 端口 1234 未开放"
    echo ""
    echo "📌 请在 LM Studio 中:"
    echo "   1. 点击左侧 'Local Server' (🔌图标)"
    echo "   2. 选择 'Qwen3.5-9B-Q4_K_M' 模型"
    echo "   3. 点击 'Start Server'"
    echo "   4. 等待绿色指示灯亮起"
fi
echo ""

# 方法 3: 尝试 API 调用
echo "🔍 方法 3: 尝试 API 调用"
RESPONSE=$(timeout 5 curl -s http://172.18.64.1:1234/v1/models 2>&1)
if echo "$RESPONSE" | grep -q "data:"; then
    echo "✅ API 调用成功!"
    echo ""
    echo "📦 可用模型:"
    echo "$RESPONSE" | python3 -m json.tool 2>/dev/null | head -20
else
    echo "❌ API 调用失败"
    echo "   响应：$RESPONSE"
fi
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "💡 提示:"
echo "   - 在 Windows 上，LM Studio 主界面会显示 'Server running on port 1234'"
echo "   - 确保防火墙没有阻止连接"
echo "   - 如果问题持续，尝试重启 LM Studio"
echo ""
