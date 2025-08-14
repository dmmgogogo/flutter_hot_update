import 'package:flutter/foundation.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

/// Shorebird 热更新管理器
/// 用于主动检查和下载Shorebird热更新
class ShorebirdUpdateManager {
  static final ShorebirdCodePush _codePush = ShorebirdCodePush();
  
  /// 检查是否有可用的热更新
  static Future<bool> checkForUpdate() async {
    try {
      // 检查当前是否有可用的更新
      final hasUpdate = await _codePush.isNewPatchAvailableForDownload();
      if (!hasUpdate) {
        debugPrint('🔍 没有发现新的热更新补丁');
        return false;
      }
      
      debugPrint('🎉 发现新的热更新补丁！');
      return true;
    } catch (e) {
      debugPrint('❌ 检查热更新失败: $e');
      return false;
    }
  }
  
  /// 下载并应用热更新
  static Future<bool> downloadAndInstallUpdate({
    void Function(double progress)? onDownloadProgress,
    void Function()? onDownloadComplete,
  }) async {
    try {
      debugPrint('🚀 开始下载热更新...');
      
      // 下载热更新补丁
      await _codePush.downloadUpdateIfAvailable();
      
      onDownloadComplete?.call();
      debugPrint('✅ 热更新下载完成！');
      
      // 注意：Shorebird的更新会在应用重启时自动生效
      return true;
    } catch (e) {
      debugPrint('❌ 下载热更新失败: $e');
      return false;
    }
  }
  
  /// 获取当前补丁信息
  static Future<Map<String, dynamic>> getCurrentPatchInfo() async {
    try {
      final currentPatchNumber = await _codePush.currentPatchNumber();
      final nextPatchNumber = await _codePush.nextPatchNumber();
      final isUpdateAvailable = await _codePush.isNewPatchAvailableForDownload();
      
      return {
        'currentPatch': currentPatchNumber ?? 0,
        'nextPatch': nextPatchNumber,
        'hasUpdate': nextPatchNumber != null,
        'isUpdateAvailable': isUpdateAvailable,
      };
    } catch (e) {
      debugPrint('❌ 获取补丁信息失败: $e');
      return {
        'currentPatch': 0,
        'nextPatch': null,
        'hasUpdate': false,
        'isUpdateAvailable': false,
      };
    }
  }
  
  /// 重启应用来应用热更新
  /// 注意：这个方法需要用户手动重启应用或者使用restart_app包
  static Future<void> restartApp() async {
    debugPrint('🔄 请重启应用来应用热更新');
    // 这里可以显示一个对话框提示用户重启应用
    // 或者使用 restart_app 包来自动重启
  }
  
  /// 一键检查并更新
  static Future<UpdateResult> checkAndUpdate({
    void Function(String message)? onProgress,
    void Function(double progress)? onDownloadProgress,
  }) async {
    try {
      onProgress?.call('🔍 正在检查热更新...');
      
      // 1. 检查是否有更新
      final hasUpdate = await checkForUpdate();
      if (!hasUpdate) {
        onProgress?.call('✅ 当前已是最新版本');
        return UpdateResult.noUpdate;
      }
      
      onProgress?.call('📦 发现新版本，开始下载...');
      
      // 2. 下载更新
      final success = await downloadAndInstallUpdate(
        onDownloadProgress: onDownloadProgress,
        onDownloadComplete: () {
          onProgress?.call('✅ 下载完成，请重启应用');
        },
      );
      
      if (success) {
        return UpdateResult.updateReady;
      } else {
        onProgress?.call('❌ 下载失败，请稍后重试');
        return UpdateResult.downloadFailed;
      }
    } catch (e) {
      onProgress?.call('❌ 更新检查失败: $e');
      return UpdateResult.error;
    }
  }
}

/// 更新结果枚举
enum UpdateResult {
  /// 没有更新
  noUpdate,
  /// 更新已准备就绪，需要重启
  updateReady,
  /// 下载失败
  downloadFailed,
  /// 发生错误
  error,
}