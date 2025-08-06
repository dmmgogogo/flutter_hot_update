#!/bin/bash

# 测试当前 Flutter + Shorebird 设置

echo "🧪 测试 Flutter + Shorebird 设置"
echo "================================"

# 检查 Flutter
echo "1. 检查 Flutter..."
if command -v flutter &> /dev/null; then
    echo "✅ Flutter 已安装"
    flutter --version | head -n 1
else
    echo "❌ Flutter 未安装"
    exit 1
fi

# 检查 Shorebird
echo ""
echo "2. 检查 Shorebird..."
export PATH="$HOME/.shorebird/bin:$PATH"
if command -v shorebird &> /dev/null; then
    echo "✅ Shorebird 已安装"
    shorebird --version | head -n 1
else
    echo "❌ Shorebird 未安装"
    exit 1
fi

# 检查项目依赖
echo ""
echo "3. 检查项目依赖..."
if [ -f "pubspec.yaml" ]; then
    echo "✅ 找到 pubspec.yaml"
    flutter pub get > /dev/null 2>&1
    echo "✅ 依赖安装完成"
else
    echo "❌ 未找到 pubspec.yaml"
    exit 1
fi

# 检查代码质量
echo ""
echo "4. 检查代码质量..."
flutter analyze --no-fatal-infos > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✅ 代码分析通过"
else
    echo "⚠️ 代码分析发现问题，但不影响运行"
fi

# 检查关键文件
echo ""
echo "5. 检查关键文件..."
files=("lib/main.dart" "lib/hot_update_manager.dart" "lib/shorebird_patches.dart" "shorebird.yaml" "SHOREBIRD_GUIDE.md")

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file 不存在"
    fi
done

echo ""
echo "6. 检查热更新服务器文件..."
server_files=("hot_update_server/start_server.py" "hot_update_server/versions/version_info.json")

for file in "${server_files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file 不存在"
    fi
done

echo ""
echo "🎯 接下来的步骤："
echo ""
echo "1. 配置 Shorebird 账户："
echo "   - 访问: https://console.shorebird.dev"
echo "   - 注册账户并登录"
echo "   - 运行: shorebird login"
echo ""
echo "2. 测试配置热更新："
echo "   - 运行: ./demo_hot_update.sh"
echo "   - 选择场景1发布初始版本"
echo ""
echo "3. 测试 JSON 热更新："
echo "   - 运行: cd hot_update_server && python3 start_server.py"
echo "   - 运行: flutter run"
echo "   - 在应用中点击"检查更新""
echo ""
echo "✅ 设置检查完成！"