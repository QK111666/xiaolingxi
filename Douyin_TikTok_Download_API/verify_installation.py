#!/usr/bin/env python3
"""
抖音 API 安装验证脚本
"""

import os
import sys

def check_installation():
    """检查安装是否成功"""
    
    print("=" * 60)
    print("🔍 抖音 API 安装验证")
    print("=" * 60)
    print()
    
    # 1. 检查项目目录
    project_path = "/mnt/d/Hermes/Douyin_TikTok_Download_API"
    if os.path.exists(project_path):
        print("✅ 项目目录存在:", project_path)
    else:
        print("❌ 项目目录不存在:", project_path)
        return False
    
    # 2. 检查关键文件
    required_files = [
        "start.py",
        "config.yaml",
        "requirements.txt",
        "README.md"
    ]
    
    print("\n📄 检查关键文件:")
    for file in required_files:
        file_path = os.path.join(project_path, file)
        if os.path.exists(file_path):
            print(f"  ✅ {file}")
        else:
            print(f"  ❌ {file} 缺失")
            return False
    
    # 3. 检查 Python 依赖
    print("\n📦 检查 Python 依赖:")
    try:
        import fastapi
        print(f"  ✅ fastapi: {fastapi.__version__}")
    except ImportError:
        print("  ❌ fastapi 未安装")
    
    try:
        import httpx
        print(f"  ✅ httpx: {httpx.__version__}")
    except ImportError:
        print("  ❌ httpx 未安装")
    
    try:
        import pydantic
        print(f"  ✅ pydantic: {pydantic.__version__}")
    except ImportError:
        print("  ❌ pydantic 未安装")
    
    # 4. 检查配置文件
    print("\n⚙️  配置文件信息:")
    config_path = os.path.join(project_path, "config.yaml")
    with open(config_path, 'r', encoding='utf-8') as f:
        content = f.read()
        if "Host_Port: 80" in content:
            print("  ✅ 端口配置：80")
        if "Download_Switch: true" in content:
            print("  ✅ 下载功能：已启用")
    
    # 5. 目录结构
    print("\n📁 目录结构:")
    for item in os.listdir(project_path):
        item_path = os.path.join(project_path, item)
        if os.path.isdir(item_path):
            print(f"  📂 {item}/")
        else:
            print(f"  📄 {item}")
    
    print()
    print("=" * 60)
    print("✅ 安装验证完成！")
    print("=" * 60)
    print()
    print("📝 下一步:")
    print("  1. 运行：cd /mnt/d/Hermes/Douyin_TikTok_Download_API")
    print("  2. 启动：python3 start.py")
    print("  3. 访问：http://localhost:80")
    print()
    
    return True

if __name__ == "__main__":
    check_installation()
