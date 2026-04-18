@echo off
REM LM Studio + Qwen3.5 快速启动脚本
REM 双击运行此脚本，自动检查并测试 LM Studio 连接

title LM Studio + Qwen3.5 启动器

echo ========================================
echo   LM Studio + Qwen3.5 启动器
echo ========================================
echo.

REM 设置颜色
color 0A

echo 📋 启动步骤:
echo.
echo 1️⃣  请在 Windows 上打开 LM Studio
echo 2️⃣  点击左侧 🔍 Search 图标
echo 3️⃣  搜索 'Qwen3.5-9B'
echo 4️⃣  选择 'lmstudio-community/Qwen3.5-9B-GGUF'
echo 5️⃣  点击 🚀 Load 按钮加载 'Qwen3.5-9B-Q4_K_M.gguf'
echo 6️⃣  点击左侧 🔌 Local Server 图标
echo 7️⃣  点击 🚀 Start Server 按钮
echo.
echo ⏳ 等待 LM Studio 启动...
echo.

REM 等待用户启动 LM Studio
pause

REM 测试 API 连接
echo 🔍 测试 API 连接...
echo.

curl -s http://localhost:1234/v1/models > temp_models.json 2>nul

if exist temp_models.json (
    echo ✅ API 连接成功!
    echo.
    echo 📦 可用模型:
    type temp_models.json
    echo.
    
    REM 测试聊天 API
    echo 💬 测试聊天 API...
    echo.
    
    curl -s http://localhost:1234/v1/chat/completions ^
        -H "Content-Type: application/json" ^
        -d "{\"model\":\"qwen3.5:9b\",\"messages\":[{\"role\":\"user\",\"content\":\"你好，请介绍一下你自己\"}],\"temperature\":0.7}" > temp_chat.json 2>nul
    
    if exist temp_chat.json (
        echo ✅ 聊天 API 测试成功!
        echo.
        echo 💬 回复:
        type temp_chat.json
        echo.
    ) else (
        echo ❌ 聊天 API 测试失败
        echo.
    )
) else (
    echo ❌ API 连接失败
    echo.
    echo ⚠️  请确保:
    echo    - LM Studio 已启动
    echo    - Qwen3.5 模型已加载
    echo    - Local Server 已启动
    echo.
)

REM 清理临时文件
del temp_models.json 2>nul
del temp_chat.json 2>nul

echo ========================================
echo   测试完成!
echo ========================================
echo.
pause
