import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class HotUpdateManager {
  // 动态选择服务器URL
  static String get _serverUrl {
    // 在模拟器中使用localhost，在真实设备上使用IP地址
    if (Platform.isIOS || Platform.isAndroid) {
      // 如果是真实设备，可以尝试使用IP地址
      // 这里可以根据需要调整
      return 'http://localhost:8000';  // 模拟器环境
      // return 'http://10.10.32.183:8000';  // 真实设备环境
    }
    return 'http://localhost:8000';
  }
  
  static const String _versionKey = 'current_version';
  static const String _bundleKey = 'current_bundle';
  
  // 检查更新
  static Future<Map<String, dynamic>?> checkForUpdates() async {
    try {
      final response = await http.get(
        Uri.parse('$_serverUrl/api/check_update'),
        headers: {'Content-Type': 'application/json'},
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data;
      }
    } catch (e) {
      print('检查更新失败: $e');
    }
    return null;
  }
  
  // 下载并应用更新包
  static Future<bool> downloadAndApplyUpdate(String bundleUrl) async {
    try {
      // 下载bundle
      final response = await http.get(Uri.parse(bundleUrl));
      if (response.statusCode != 200) {
        return false;
      }
      
      final bundleData = json.decode(response.body);
      
      // 保存到本地
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_bundleKey, response.body);
      await prefs.setString(_versionKey, bundleData['version']);
      
      return true;
    } catch (e) {
      print('下载更新失败: $e');
      return false;
    }
  }
  
  // 获取当前版本
  static Future<String> getCurrentVersion() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_versionKey) ?? '1.0.0';
  }
  
  // 获取当前bundle配置
  static Future<Map<String, dynamic>?> getCurrentBundle() async {
    final prefs = await SharedPreferences.getInstance();
    final bundleString = prefs.getString(_bundleKey);
    if (bundleString != null) {
      return json.decode(bundleString);
    }
    return null;
  }
  
  // 应用bundle配置到UI
  static Map<String, dynamic> getUIConfig(Map<String, dynamic>? bundle) {
    if (bundle == null) {
      return {
        'title': '热更新测试 v1.0.0',
        'main_color': 'Colors.blue',
        'welcome_message': '欢迎使用热更新测试应用',
        'new_features': <String>[],
        'dark_mode_support': false,
        'layout_style': 'default',
        'enable_animations': false,
        'banners': <Map<String, dynamic>>[],
      };
    }
    
    final uiUpdates = bundle['ui_updates'] as Map<String, dynamic>? ?? {};
    return {
      'title': uiUpdates['title'] ?? '热更新测试',
      'main_color': uiUpdates['main_color'] ?? 'Colors.blue',
      'welcome_message': uiUpdates['welcome_message'] ?? '欢迎使用热更新测试应用',
      'new_features': uiUpdates['new_features'] ?? <String>[],
      'dark_mode_support': uiUpdates['dark_mode_support'] ?? false,
      'layout_style': uiUpdates['layout_style'] ?? 'default',
      'enable_animations': uiUpdates['enable_animations'] ?? false,
      'banners': uiUpdates['banners'] ?? <Map<String, dynamic>>[],
    };
  }
  
  // 获取Banner配置
  static List<Map<String, dynamic>> getBanners(Map<String, dynamic>? bundle) {
    if (bundle == null) return [];
    
    final uiUpdates = bundle['ui_updates'] as Map<String, dynamic>? ?? {};
    final banners = uiUpdates['banners'] as List? ?? [];
    return banners.cast<Map<String, dynamic>>();
  }
}