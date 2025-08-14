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


### 2. 发布补丁

```bash
# 发布 Android 热更新补丁
shorebird patch android

# 发布 iOS 热更新补丁
shorebird patch ios
```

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

## 🎉 总结

通过 Shorebird，我们可以：
- ✅ 快速修复线上问题
- ✅ 动态调整用户体验  
- ✅ 实现功能的灰度发布
- ✅ 无需等待应用商店审核

这为 Flutter 应用的迭代和维护提供了极大的便利！