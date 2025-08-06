import 'package:flutter/material.dart';
import 'hot_update_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '热更新测试',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HotUpdateTestPage(),
    );
  }
}

class HotUpdateTestPage extends StatefulWidget {
  const HotUpdateTestPage({super.key});

  @override
  State<HotUpdateTestPage> createState() => _HotUpdateTestPageState();
}

class _HotUpdateTestPageState extends State<HotUpdateTestPage> {
  String _currentVersion = "1.0.0";
  String _statusMessage = "准备就绪";
  bool _isUpdating = false;
  int _testCounter = 0;
  Map<String, dynamic> _uiConfig = {};
  List<Map<String, dynamic>> _availableUpdates = [];
  List<Map<String, dynamic>> _banners = [];
  final Set<String> _closedBanners = <String>{};
  
  // Shorebird 热更新相关状态
  String _shorebirdMessage = "Shorebird代码热更新演示";
  bool _showNewFeature = false;
  final List<String> _dynamicFeatures = ["原始功能1", "原始功能2"];

  @override
  void initState() {
    super.initState();
    _loadCurrentConfig();
  }

  Future<void> _loadCurrentConfig() async {
    final version = await HotUpdateManager.getCurrentVersion();
    final bundle = await HotUpdateManager.getCurrentBundle();
    final uiConfig = HotUpdateManager.getUIConfig(bundle);
    final banners = HotUpdateManager.getBanners(bundle);

    setState(() {
      _currentVersion = version;
      _uiConfig = uiConfig;
      _banners = banners;
    });
  }

  Future<void> _checkForUpdates() async {
    setState(() {
      _isUpdating = true;
      _statusMessage = "正在检查更新...";
    });

    final updateInfo = await HotUpdateManager.checkForUpdates();

    if (updateInfo != null) {
      final availableVersions = updateInfo['available_versions'] as List? ?? [];
      setState(() {
        _availableUpdates = availableVersions.cast<Map<String, dynamic>>();
        _statusMessage = "发现 ${_availableUpdates.length} 个可用更新";
        _isUpdating = false;
      });
    } else {
      setState(() {
        _statusMessage = "检查更新失败 - 请确保服务器正在运行";
        _isUpdating = false;
      });
    }
  }

  Future<void> _applyUpdate(Map<String, dynamic> update) async {
    setState(() {
      _isUpdating = true;
      _statusMessage = "正在下载 ${update['version']}...";
    });

    final success =
        await HotUpdateManager.downloadAndApplyUpdate(update['bundle_url']);

    if (success) {
      setState(() {
        _statusMessage = "正在应用更新...";
      });

      // 模拟应用过程
      await Future.delayed(const Duration(seconds: 1));

      // 重新加载配置
      await _loadCurrentConfig();

      setState(() {
        _statusMessage = "更新成功！应用已重新配置";
        _isUpdating = false;
        _availableUpdates = [];
        _closedBanners.clear(); // 清空已关闭banner列表，让新版本的banner能够显示
      });
    } else {
      setState(() {
        _statusMessage = "更新失败";
        _isUpdating = false;
      });
    }
  }

  void _incrementCounter() {
    setState(() {
      _testCounter++;
    });
  }

  // 这些方法可以通过 Shorebird 热更新修改
  void _toggleNewFeature() {
    setState(() {
      _showNewFeature = !_showNewFeature;
      if (_showNewFeature) {
        _shorebirdMessage = "🚀 新功能已激活！这是通过Shorebird热更新实现的";
      } else {
        _shorebirdMessage = "Shorebird代码热更新演示";
      }
    });
  }

  void _addDynamicFeature() {
    setState(() {
      _dynamicFeatures.add("热更新功能 ${_dynamicFeatures.length + 1}");
      _shorebirdMessage = "通过Shorebird添加了新功能！";
    });
  }

  String _getWelcomeMessage() {
    // 这个方法的返回值可以通过热更新修改
    return "欢迎体验Shorebird热代码更新！";
  }

  Color _getDynamicColor() {
    // 这个方法可以通过热更新修改颜色逻辑
    return _showNewFeature ? Colors.green : Colors.blue;
  }

  void _closeBanner(String bannerId) {
    setState(() {
      _closedBanners.add(bannerId);
    });
  }

  Color _getColorFromString(String colorString) {
    switch (colorString) {
      case 'Colors.green':
        return Colors.green;
      case 'Colors.purple':
        return Colors.purple;
      case 'Colors.orange':
        return Colors.orange;
      case 'Colors.red':
        return Colors.red;
      case 'Colors.amber':
        return Colors.amber;
      case 'Colors.teal':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }

  IconData _getIconFromString(String iconString) {
    switch (iconString) {
      case 'Icons.local_offer':
        return Icons.local_offer;
      case 'Icons.info_outline':
        return Icons.info_outline;
      case 'Icons.announcement':
        return Icons.announcement;
      case 'Icons.warning':
        return Icons.warning;
      case 'Icons.new_releases':
        return Icons.new_releases;
      case 'Icons.campaign':
        return Icons.campaign;
      default:
        return Icons.info;
    }
  }

  Widget _buildBanner(Map<String, dynamic> banner) {
    final bannerId = banner['id'] as String? ?? '';
    final title = banner['title'] as String? ?? '';
    final message = banner['message'] as String? ?? '';
    final backgroundColor = _getColorFromString(banner['background_color'] as String? ?? 'Colors.blue');
    final textColor = _getColorFromString(banner['text_color'] as String? ?? 'Colors.white');
    final icon = _getIconFromString(banner['icon'] as String? ?? 'Icons.info');
    final closable = banner['closable'] as bool? ?? false;
    
    // 如果banner已被关闭，不显示
    if (_closedBanners.contains(bannerId)) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        color: backgroundColor,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Icon(icon, color: textColor, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    if (title.isNotEmpty && message.isNotEmpty)
                      const SizedBox(height: 4),
                    if (message.isNotEmpty)
                      Text(
                        message,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                        ),
                      ),
                  ],
                ),
              ),
              if (closable)
                IconButton(
                  icon: Icon(Icons.close, color: textColor),
                  onPressed: () => _closeBanner(bannerId),
                  iconSize: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = _uiConfig['title'] ?? '热更新测试';
    final mainColor =
        _getColorFromString(_uiConfig['main_color'] ?? 'Colors.blue');
    final welcomeMessage = _uiConfig['welcome_message'] ?? '欢迎使用热更新测试应用';
    final newFeatures =
        (_uiConfig['new_features'] as List?)?.cast<String>() ?? <String>[];
    final enableAnimations = _uiConfig['enable_animations'] ?? false;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: mainColor.withOpacity(0.1),
        title: Text(title,
            style: TextStyle(color: mainColor, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 动态Banner区域
              if (_banners.isNotEmpty) ...[
                ..._banners.map((banner) => _buildBanner(banner)),
                const SizedBox(height: 16),
              ],
              Card(
                elevation: enableAnimations ? 8 : 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.update,
                        size: 64,
                        color: mainColor,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '当前版本: $_currentVersion',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: mainColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '状态: $_statusMessage',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        welcomeMessage,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      if (newFeatures.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        const Text('新功能:',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ...newFeatures.map((feature) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,
                                      color: mainColor, size: 16),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(feature)),
                                ],
                              ),
                            )),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Shorebird 热更新演示区域
              Card(
                color: Colors.grey[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.rocket_launch, color: _getDynamicColor()),
                          const SizedBox(width: 8),
                          Text(
                            'Shorebird 热代码更新',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: _getDynamicColor(),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _getWelcomeMessage(),
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _shorebirdMessage,
                        style: TextStyle(
                          color: _getDynamicColor(),
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: _toggleNewFeature,
                            icon: Icon(_showNewFeature ? Icons.visibility_off : Icons.visibility),
                            label: Text(_showNewFeature ? '关闭新功能' : '开启新功能'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _getDynamicColor(),
                              foregroundColor: Colors.white,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: _addDynamicFeature,
                            icon: const Icon(Icons.add_circle),
                            label: const Text('添加功能'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: mainColor,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      if (_showNewFeature) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green.withOpacity(0.3)),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                '🆕 热更新新功能',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '这个区域是通过Shorebird热更新动态显示的！\n计数器值: $_testCounter',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (_dynamicFeatures.length > 2) ...[
                        const SizedBox(height: 16),
                        const Text('动态添加的功能:', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ..._dynamicFeatures.skip(2).map((feature) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.fiber_new, color: Colors.orange, size: 16),
                              const SizedBox(width: 4),
                              Text(feature, style: const TextStyle(color: Colors.orange)),
                            ],
                          ),
                        )),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isUpdating ? null : _checkForUpdates,
                      style:
                          ElevatedButton.styleFrom(backgroundColor: mainColor),
                      child: _isUpdating
                          ? const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('检查中...',
                                    style: TextStyle(color: Colors.white)),
                              ],
                            )
                          : const Text('检查更新',
                              style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
              if (_availableUpdates.isNotEmpty) ...[
                const SizedBox(height: 16),
                Card(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          '可用更新',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      ..._availableUpdates.map((update) => ListTile(
                            leading: Icon(
                              update['mandatory'] == true
                                  ? Icons.priority_high
                                  : Icons.info,
                              color: update['mandatory'] == true
                                  ? Colors.red
                                  : mainColor,
                            ),
                            title: Text('版本 ${update['version']}'),
                            subtitle: Text(update['release_notes'] ?? ''),
                            trailing: ElevatedButton(
                              onPressed: _isUpdating
                                  ? null
                                  : () => _applyUpdate(update),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: update['mandatory'] == true
                                    ? Colors.red
                                    : mainColor,
                              ),
                              child: Text(
                                update['mandatory'] == true ? '强制更新' : '应用',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          )),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
