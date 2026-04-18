#!/bin/bash
# 简化版 LM Studio 连接测试

echo "🔍 测试 LM Studio 连接..."
echo ""
echo "配置:"
echo "  URL: http://localhost:1234/v1"
echo "  Model: qwen3.5:9b"
echo ""

# 测试 API 连接
echo "📡 测试 API 连接..."
curl -s http://localhost:1234/v1/models | python3 -m json.tool

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ API 连接成功！"
else
    echo ""
    echo "❌ API 连接失败"
    echo "请确认:"
    echo "  1. LM Studio 已启动"
    echo "  2. Local Server 已启动 (端口 1234)"
    echo "  3. 模型已加载"
fi
