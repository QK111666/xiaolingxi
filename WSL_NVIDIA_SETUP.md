# WSL2 NVIDIA GPU 配置指南
# =========================
# 
# 这个配置需要在 WINDOWS 端执行，不是在 WSL 内！
#
# 步骤 1: 在 Windows PowerShell (管理员) 中运行:
# -----------------------------------------------
# 
# 1. 检查 WSL 版本
#    wsl --list --verbose
#
# 2. 更新 WSL (需要 Windows 11 22H2 或更高版本)
#    wsl --update
#
# 3. 安装 NVIDIA WSL 驱动
#    下载地址：https://www.nvidia.com/drivers/checksum/
#    下载 "NVIDIA Driver for WSL" (不是普通驱动！)
#    运行安装程序
#
# 4. 重启 WSL
#    wsl --shutdown
#
# 步骤 2: 在 WSL 中验证
# -------------------
# 重启 WSL 后，在 WSL 终端运行:
#    nvidia-smi
#    python3 -c "import torch; print(torch.cuda.is_available())"
#
# 步骤 3: 配置 sudo 免密码 (可选)
# ------------------------------
# 在 WSL 中运行:
#    echo 'your_username ALL=(ALL) NOPASSWD: ALL' | sudo tee /etc/sudoers.d/your_username
#
# 注意：
# - 必须在 Windows 安装 NVIDIA WSL 专用驱动
# - 普通 NVIDIA 驱动不支持 WSL GPU 直通
# - 需要 Windows 11 22H2+ 或 Windows 10 21H1+
