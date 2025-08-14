// Shorebird 热更新补丁示例文件
// 这个文件展示了可以通过 Shorebird 进行热更新的代码示例

class ShorebirdPatches {
  // 版本 1.0.1 - 修改欢迎消息
  static String getWelcomeMessageV1() {
    return "🚀 热更新成功！这条消息已经通过Shorebird patch更新了！";
  }
  
  // 版本 1.0.2 - 添加新的颜色逻辑
  static String getColorSchemeV2() {
    return "orange"; // 热更新：紫色改为橙色
  }
  
  // 版本 1.0.3 - 添加新功能
  static List<String> getNewFeaturesV3() {
    return [
      "🚀 通过热更新添加的新功能1",
      "⚡ 通过热更新添加的新功能2", 
      "🎨 通过热更新添加的新功能3",
      "📱 支持更多手势操作",
      "🔄 自动同步数据功能"
    ];
  }
  
  // 版本 1.0.4 - 修改业务逻辑
  static int calculateCounterV4(int currentValue) {
    // 原逻辑: +1
    // 热更新逻辑: +5 (更大的增量)
    return currentValue + 5;
  }
  
  // 版本 1.0.5 - 添加动画效果配置
  static Map<String, dynamic> getAnimationConfigV5() {
    return {
      "enable_bounce": true,
      "animation_duration": 800,
      "scale_factor": 1.2,
      "rotate_angle": 15.0,
    };
  }
  
  // 版本 1.0.6 - 修改消息文本
  static String getShorebirdMessageV6(bool isFeatureEnabled) {
    if (isFeatureEnabled) {
      return "🔥 最新版本！通过Shorebird实现的热代码更新太棒了！";
    } else {
      return "💡 点击按钮体验Shorebird的神奇热更新功能";
    }
  }
}

// 使用示例：
// 在 main.dart 中，可以通过以下方式使用这些补丁：
/*
String _getWelcomeMessage() {
  // 原始版本
  // return "欢迎体验Shorebird热代码更新！";
  
  // 热更新版本 - 只需要修改这一行代码并发布补丁
  return ShorebirdPatches.getWelcomeMessageV1();
}
*/