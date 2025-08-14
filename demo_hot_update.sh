#!/bin/bash

# Shorebird 热更新演示脚本
# 此脚本演示如何使用 Shorebird 进行代码热更新

set -e

# 设置 Shorebird PATH
export PATH="$HOME/.shorebird/bin:$PATH"

echo "🚀 Shorebird 热更新演示脚本"
echo "================================"

# 检查是否安装了 Shorebird
if ! command -v shorebird &> /dev/null; then
    echo "❌ Shorebird CLI 未安装"
    echo "请先运行: curl --proto '=https' --tlsv1.2 https://raw.githubusercontent.com/shorebirdtech/install/main/install.sh -sSf | bash"
    exit 1
fi

echo "✅ Shorebird CLI 已安装"
shorebird --version

# 检查是否已登录
echo ""
echo "📋 检查登录状态..."
LOGIN_OUTPUT=$(shorebird login 2>&1)

if echo "$LOGIN_OUTPUT" | grep -q "already logged in"; then
    echo "✅ 已登录 Shorebird"
elif echo "$LOGIN_OUTPUT" | grep -q "Successfully logged in"; then
    echo "✅ 登录成功"
else
    echo "❌ 未登录 Shorebird"
    echo "请运行: shorebird login"
    exit 1
fi

# 初始化项目（如果尚未初始化）
echo ""
echo "🔧 初始化 Shorebird 项目..."
if [ ! -f "shorebird.yaml" ]; then
    echo "初始化 Shorebird..."
    shorebird init --force
else
    echo "✅ Shorebird 项目已初始化"
fi

# 项目准备就绪
echo ""
echo "📱 Shorebird 项目准备完成"
echo "💡 应用会在首次发布时自动创建"

echo ""
echo "🎯 演示场景选择:"
echo "1) 发布初始版本"
echo "2) 演示热更新 - 修改欢迎消息"
echo "3) 演示热更新 - 更改主题颜色"
echo "4) 演示热更新 - 启用新功能"
echo "5) 查看更新历史"
echo "6) 回滚更新"

read -p "请选择要演示的场景 (1-6): " choice

case $choice in
    1)
        echo ""
        echo "📦 发布初始版本..."
        flutter clean
        flutter pub get
        shorebird release ios
        echo "✅ 初始版本发布完成"
        echo "现在可以安装应用并测试基础功能"
        ;;
    2)
        echo ""
        echo "✏️ 演示热更新 - 修改欢迎消息"
        
        # 备份原始文件
        cp lib/main.dart lib/main.dart.backup
        
        # 修改欢迎消息
        sed -i.tmp 's/return "欢迎体验Shorebird热代码更新！";/return "🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉 通过Shorebird成功热更新了这条消息！";/' lib/main.dart
        rm lib/main.dart.tmp
        
        echo "📝 已修改欢迎消息"
        echo "🚀 发布热更新补丁..."
        shorebird patch ios
        
        echo "✅ 热更新补丁发布完成！"
        echo "🔄 请重启应用查看更新效果"
        
        # 恢复原始文件
        mv lib/main.dart.backup lib/main.dart
        ;;
    3)
        echo ""
        echo "🎨 演示热更新 - 更改主题颜色"
        
        # 备份原始文件
        cp lib/main.dart lib/main.dart.backup
        
        # 修改主题颜色从蓝色改为紫色
        sed -i.tmp 's/return _showNewFeature ? Colors.green : Colors.blue;/return _showNewFeature ? Colors.green : Colors.purple;/' lib/main.dart
        rm lib/main.dart.tmp
        
        echo "🎨 已修改主题颜色为紫色"
        echo "🚀 发布热更新补丁..."
        shorebird patch ios
        
        echo "✅ 热更新补丁发布完成！"
        echo "🔄 请重启应用查看主题颜色变化"
        
        # 恢复原始文件
        mv lib/main.dart.backup lib/main.dart
        ;;
    4)
        echo ""
        echo "🆕 演示热更新 - 启用新功能"
        
        # 备份原始文件
        cp lib/main.dart lib/main.dart.backup
        
        # 修改新功能默认为启用
        sed -i.tmp 's/bool _showNewFeature = false;/bool _showNewFeature = true;/' lib/main.dart
        rm lib/main.dart.tmp
        
        echo "🆕 已默认启用新功能区域"
        echo "🚀 发布热更新补丁..."
        shorebird patch ios
        
        echo "✅ 热更新补丁发布完成！"
        echo "🔄 请重启应用，新功能区域将自动显示"
        
        # 恢复原始文件
        mv lib/main.dart.backup lib/main.dart
        ;;
    5)
        echo ""
        echo "📊 查看更新历史..."
        shorebird patches list
        ;;
    6)
        echo ""
        echo "⏪ 回滚最新更新..."
        shorebird patches rollback
        echo "✅ 回滚完成"
        ;;
    *)
        echo "❌ 无效选择"
        exit 1
        ;;
esac

echo ""
echo "🎉 演示完成！"
echo ""
echo "💡 小贴士:"
echo "- 每次修改代码后，使用 'shorebird patch ios' 推送更新"
echo "- 使用 'shorebird patches list' 查看所有补丁"
echo "- 使用 'shorebird patches rollback' 回滚更新"
echo "- 在应用中重启或等待自动检查来获取更新"