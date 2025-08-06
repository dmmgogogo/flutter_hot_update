# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

这是一个Flutter热更新测试项目，实现了完整的热更新功能演示，包括：
- 模拟热更新服务器 (Python HTTP服务器)
- 动态UI配置系统 (通过JSON配置实时更改界面)
- 网络请求和本地存储 (SharedPreferences)
- 多版本更新包管理

## Common Development Commands

### Project Setup
```bash
flutter pub get                # Install Flutter dependencies
```

### Development
```bash
flutter run                    # Run in development mode with hot reload
flutter run --release          # Run in release mode
flutter build apk              # Build Android APK
flutter build ios              # Build iOS app
flutter build web              # Build web version
```

### Testing and Quality
```bash
flutter test                   # Run all tests
flutter analyze                # Run static analysis
flutter format .               # Format all Dart files
```

### Hot Update Server (必须先启动才能测试热更新)
```bash
cd hot_update_server
python3 start_server.py        # Start mock hot update server on port 8000
```

## Architecture Overview

### Core Components
- **HotUpdateManager** (`lib/hot_update_manager.dart`): 核心热更新逻辑
  - 检查服务器更新 (`checkForUpdates()`)
  - 下载和应用更新包 (`downloadAndApplyUpdate()`)
  - 版本管理和本地存储
  - 动态UI配置解析

- **HotUpdateTestPage** (`lib/main.dart`): 主界面
  - 实时状态显示和进度指示
  - 支持多种UI主题色彩 (蓝色/绿色/紫色/橙色/红色)
  - 动态功能列表和动画效果
  - 版本检查和更新应用流程

### Hot Update Server Structure
- `hot_update_server/start_server.py`: HTTP服务器，提供API端点
- `hot_update_server/versions/version_info.json`: 可用更新版本列表
- `hot_update_server/bundles/bundle_*.json`: 各版本的UI配置包

### API Endpoints
- `GET /api/check_update`: 检查可用更新
- `GET /bundles/bundle_x.x.x.json`: 下载指定版本的更新包

## Hot Update Configuration Format

更新包使用JSON格式，支持以下UI配置：
```json
{
  "version": "1.0.1",
  "ui_updates": {
    "title": "应用标题",
    "main_color": "Colors.green|purple|orange|red|blue",
    "welcome_message": "欢迎消息",
    "new_features": ["功能1", "功能2"],
    "enable_animations": true|false,
    "dark_mode_support": true|false
  }
}
```

## Testing Workflow

1. **启动服务器**: `cd hot_update_server && python3 start_server.py`
2. **运行应用**: `flutter run`
3. **检查更新**: 点击应用中的"检查更新"按钮
4. **应用更新**: 选择可用版本，观察UI动态变化
5. **验证热重载**: 修改代码保存，确认Flutter热重载正常工作

## Available Test Versions

- **v1.0.1**: 绿色主题，UI修复
- **v1.0.2**: 紫色主题，深色模式支持  
- **v1.1.0**: 橙色主题，重大更新 (强制更新)

每个版本都会动态改变应用的颜色主题、欢迎消息和功能列表，无需重新编译应用。

## Shorebird 代码热更新

项目同时集成了 Shorebird 代码热更新功能，实现真正的代码级热更新：

### Shorebird 相关文件
- `shorebird.yaml`: Shorebird 配置文件
- `lib/shorebird_patches.dart`: 热更新补丁示例代码
- `SHOREBIRD_GUIDE.md`: 详细的 Shorebird 使用指南

### Shorebird 命令
```bash
shorebird login                # 登录 Shorebird 账户
shorebird init                 # 初始化项目
shorebird apps create android  # 创建 Android 应用
shorebird release android      # 发布初始版本
shorebird patch android        # 发布热更新补丁
```

### 热更新演示功能
- **动态消息更新**: `_getWelcomeMessage()` 方法可热更新
- **颜色主题切换**: `_getDynamicColor()` 方法支持动态修改
- **新功能开关**: `_toggleNewFeature()` 可通过热更新启用
- **功能列表更新**: `_dynamicFeatures` 支持动态添加项目

### 使用流程
1. 注册 Shorebird 账户: https://console.shorebird.dev
2. 登录并初始化项目
3. 发布应用的初始版本
4. 修改代码中的可热更新部分
5. 发布补丁进行热更新测试