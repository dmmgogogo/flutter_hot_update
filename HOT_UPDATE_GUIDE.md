# Flutter 热更新测试指南

## 概述

这是一个完整的Flutter热更新测试环境，包含：
- 模拟热更新服务器
- 动态UI配置系统  
- 真实的网络请求和本地存储
- 多个测试版本的更新包

## 🚀 快速开始

### 1. 启动模拟服务器

```bash
# 在项目根目录下运行
cd hot_update_server
python3 start_server.py
```

服务器启动后会显示：
```
🚀 热更新服务器启动成功！
📍 本地访问: http://localhost:8000
📱 移动设备访问: http://10.10.32.183:8000
🔍 检查更新: http://10.10.32.183:8000/api/check_update
📦 Bundle下载: http://10.10.32.183:8000/bundles/bundle_x.x.x.json
```

**重要**: 服务器现在使用你的本机IP地址，这样Flutter应用就能从模拟器/设备访问到服务器了。

### 2. 启动Flutter应用

```bash
# 在新的终端窗口中
flutter run
```

## 📱 测试流程

### 基础测试
1. **启动应用** - 查看默认界面（蓝色主题，v1.0.0）
2. **点击"检查更新"** - 应用会从服务器获取可用更新列表
3. **选择更新版本** - 点击对应版本的"应用"按钮
4. **观察变化** - 界面会根据更新包动态改变颜色、文字等

### 可用的测试版本

#### v1.0.1 - UI修复版本
- **主色调**: 绿色
- **更新内容**: 修复了UI显示问题
- **界面变化**: 绿色主题，优化加载动画

#### v1.0.2 - 深色模式支持
- **主色调**: 紫色  
- **更新内容**: 添加深色模式支持
- **界面变化**: 紫色主题，新功能列表

#### v1.1.0 - 重大更新（强制）
- **主色调**: 橙色
- **更新内容**: 全新界面设计
- **界面变化**: 橙色主题，现代化设计，增强动画效果

## 🔧 自定义热更新内容

### 修改现有版本

编辑 `hot_update_server/bundles/bundle_x.x.x.json` 文件：

```json
{
  "version": "1.0.1",
  "bundle_id": "com.example.flutter_hot_update", 
  "checksum": "abc123def456",
  "ui_updates": {
    "title": "你的自定义标题",
    "main_color": "Colors.red",           // Colors.green, Colors.purple, Colors.orange, Colors.red
    "welcome_message": "你的欢迎消息",
    "new_features": [
      "新功能1",
      "新功能2"
    ],
    "dark_mode_support": true,
    "layout_style": "modern",             // default, modern
    "enable_animations": true
  },
  "timestamp": "2024-01-15T10:30:00Z"
}
```

### 添加新版本

1. **创建新的bundle文件**: `hot_update_server/bundles/bundle_x.x.x.json`
2. **更新版本信息**: 编辑 `hot_update_server/versions/version_info.json`

```json
{
  "current_version": "1.0.0",
  "available_versions": [
    {
      "version": "1.0.3",                 // 新版本号
      "bundle_url": "http://localhost:8000/bundles/bundle_1.0.3.json",
      "release_notes": "你的更新说明",
      "mandatory": false,                 // true为强制更新
      "min_app_version": "1.0.0"
    }
  ]
}
```

## 🎨 支持的UI配置选项

### 颜色主题
- `Colors.blue` (默认)
- `Colors.green` 
- `Colors.purple`
- `Colors.orange`
- `Colors.red`

### 布局样式  
- `default` - 标准布局
- `modern` - 现代化布局（更高阴影效果）

### 功能开关
- `dark_mode_support` - 深色模式支持
- `enable_animations` - 启用动画效果

## 🧪 测试场景

### 1. 网络异常测试
- 关闭服务器，测试"检查更新失败"提示
- 重启服务器，验证恢复正常

### 2. 版本回退测试  
- 应用高版本更新后，再应用低版本更新
- 验证版本号和UI是否正确切换

### 3. 强制更新测试
- 测试v1.1.0的强制更新功能
- 观察强制更新的红色警告图标

### 4. 热重载测试
- 修改代码后保存，验证Flutter热重载
- 使用测试计数器验证状态保持

## 📝 开发说明

### 核心文件
- `lib/main.dart` - 主应用界面
- `lib/hot_update_manager.dart` - 热更新核心逻辑
- `hot_update_server/` - 模拟服务器和更新包

### 存储机制
- 使用SharedPreferences保存当前版本和bundle配置
- 支持离线使用已下载的配置

### API端点
- `GET /api/check_update` - 检查可用更新
- `GET /bundles/bundle_x.x.x.json` - 下载更新包

## 🐛 故障排除

### 常见问题
1. **"检查更新失败"** - 确保服务器正在运行
2. **UI不变化** - 检查bundle文件的JSON格式
3. **网络错误** - 确认端口8000没有被占用

### 调试技巧
- 查看Flutter控制台输出
- 检查服务器终端的请求日志
- 使用浏览器访问API端点验证数据