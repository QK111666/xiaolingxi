@echo off
title cc-haha + LM Studio 启动器

echo ╔════════════════════════════════════════════════════════╗
echo ║   cc-haha + LM Studio 启动器                           ║
echo ╚════════════════════════════════════════════════════════╝
echo.

echo 📌 检查 LM Studio Local Server...
echo.

curl -s http://localhost:1234/v1/models >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ LM Studio Local Server 运行正常
    echo.
) else (
    echo ❌ LM Studio Local Server 未启动
    echo.
    echo 📌 请在 LM Studio 中:
    echo   1. 点击左侧 Developer → Local Server
    echo   2. 点击 "Stopped" 旁边的开关
    echo   3. 等待绿色指示灯亮起
    echo.
    pause
    exit /b 1
)

echo 📌 启动 cc-haha...
echo.
echo 💡 提示：cc-haha 将使用 LM Studio 的 Qwen3.5 模型
echo.

cd /d /mnt/d/Hermes/repos/cc-haha
python -m cc_haha

pause
