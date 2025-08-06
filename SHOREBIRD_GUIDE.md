# Shorebird 代码热更新使用指南

## 概述

本项目集成了 Shorebird 代码热更新功能，可以在不重新发布应用的情况下推送代码更新。

## 🚀 快速开始

### 1. 账户设置

```bash
# 访问 Shorebird 控制台注册账户
open https://console.shorebird.dev

# 登录 Shorebird CLI
shorebird login
```

### 2. 初始化项目

```bash
# 在项目根目录初始化 Shorebird
shorebird init

# 这会创建 shorebird.yaml 配置文件并设置项目
```

### 3. 创建应用

```bash
# 创建 Android 应用
shorebird apps create android

# 创建 iOS 应用  
shorebird apps create ios
```

### 4. 发布初始版本

```bash
# 构建并发布 Android 版本
shorebird release android

# 构建并发布 iOS 版本
shorebird release ios
```

## 📱 热更新演示功能

本项目包含以下可热更新的功能演示：

### 1. 动态消息更新
- **位置**: `_getWelcomeMessage()` 方法
- **功能**: 可以通过热更新修改欢迎消息文本
- **演示**: 修改 `lib/shorebird_patches.dart` 中的消息内容

### 2. 颜色主题切换
- **位置**: `_getDynamicColor()` 方法  
- **功能**: 可以动态修改应用主色调
- **演示**: 从蓝色热更新为绿色/紫色等

### 3. 新功能开关
- **位置**: `_toggleNewFeature()` 方法
- **功能**: 可以通过热更新启用/禁用新功能区域
- **演示**: 动态显示/隐藏功能面板

### 4. 功能列表更新
- **位置**: `_dynamicFeatures` 列表
- **功能**: 可以通过热更新添加新的功能项目
- **演示**: 动态添加功能到列表中

## 🔧 发布热更新

### 1. 修改代码

例如，修改欢迎消息：

```dart
// 在 lib/main.dart 中修改
String _getWelcomeMessage() {
  // 原始版本
  // return "欢迎体验Shorebird热代码更新！";
  
  // 热更新版本
  return "🎉 通过Shorebird成功热更新了这条消息！";
}
```

### 2. 发布补丁

```bash
# 发布 Android 热更新补丁
shorebird patch android

# 发布 iOS 热更新补丁
shorebird patch ios
```

### 3. 验证更新

- 重启应用或等待自动检查更新
- 观察界面变化，确认热更新生效

## 📋 热更新最佳实践

### ✅ 可以热更新的内容

1. **业务逻辑修改**
   ```dart
   // 计算逻辑更新
   int calculateNewValue(int input) {
     return input * 2; // 可以修改为 * 3
   }
   ```

2. **UI文本和消息**
   ```dart
   // 文本内容更新
   String getButtonText() {
     return "新的按钮文本";
   }
   ```

3. **颜色和样式**
   ```dart
   // 颜色主题更新
   Color getThemeColor() {
     return Colors.purple; // 可以修改颜色
   }
   ```

4. **功能开关**
   ```dart
   // 功能控制
   bool isFeatureEnabled() {
     return true; // 可以开启/关闭功能
   }
   ```

### ❌ 不能热更新的内容

1. **添加新的依赖包**
2. **修改原生代码 (Android/iOS)**
3. **更改应用权限**
4. **修改应用图标和启动页**
5. **添加新的 Asset 资源**

### 🎯 热更新策略

1. **小幅修改**: 适合bug修复和文本更新
2. **功能开关**: 通过热更新启用已有代码
3. **业务逻辑**: 修改计算方法和处理流程
4. **用户体验**: 调整交互反馈和提示

## 🧪 测试场景

### 场景 1: 修改欢迎消息
1. 修改 `_getWelcomeMessage()` 返回值
2. 发布补丁: `shorebird patch android`
3. 重启应用验证更新

### 场景 2: 更改主题色彩
1. 修改 `_getDynamicColor()` 返回值
2. 发布补丁并验证颜色变化

### 场景 3: 启用新功能
1. 修改 `_showNewFeature` 初始值为 `true`
2. 发布补丁，新功能区域自动显示

### 场景 4: 添加功能项目
1. 修改 `_dynamicFeatures` 初始列表
2. 发布补丁，新项目自动出现

## 📊 监控和分析

### 查看补丁状态
```bash
# 查看所有补丁
shorebird patches list

# 查看补丁详情
shorebird patches info <patch-id>
```

### 回滚更新
```bash
# 回滚到上一个版本
shorebird patches rollback
```

## 🔍 故障排除

### 常见问题

1. **热更新不生效**
   - 检查网络连接
   - 确认补丁发布成功
   - 重启应用

2. **编译错误**
   - 确保代码语法正确
   - 检查是否违反热更新限制

3. **功能异常**
   - 使用回滚功能恢复
   - 检查业务逻辑完整性

### 调试技巧

1. **启用调试日志**
   ```dart
   // 在应用中添加日志
   print('Shorebird patch applied: ${DateTime.now()}');
   ```

2. **分步测试**
   - 每次只修改一个功能
   - 逐步验证更新效果

3. **本地测试**
   - 使用 `flutter run` 先测试代码
   - 确认无误后再发布补丁

## 🎉 总结

通过 Shorebird，我们可以：
- ✅ 快速修复线上问题
- ✅ 动态调整用户体验  
- ✅ 实现功能的灰度发布
- ✅ 无需等待应用商店审核

这为 Flutter 应用的迭代和维护提供了极大的便利！