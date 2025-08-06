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

  @override
  void initState() {
    super.initState();
    _loadCurrentConfig();
  }

  Future<void> _loadCurrentConfig() async {
    final version = await HotUpdateManager.getCurrentVersion();
    final bundle = await HotUpdateManager.getCurrentBundle();
    final uiConfig = HotUpdateManager.getUIConfig(bundle);

    setState(() {
      _currentVersion = version;
      _uiConfig = uiConfig;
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
      default:
        return Colors.blue;
    }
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
