import 'package:flutter/material.dart';
import 'package:start/theme/config.dart';
import 'package:start/theme/manager.dart';
import 'package:start/widgets/widgets.dart';

// 全局主题管理器
final themeManager = ThemeManager();

void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    // 监听主题变化
    themeManager.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    themeManager.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, // 去掉右上角的 DEBUG 标志
      // 使用优化后的主题
      theme: ThemeConfig.lightTheme, // 亮色主题
      darkTheme: ThemeConfig.darkTheme, // 暗色主题
      themeMode: themeManager.themeMode, // 优先使用全局设置，没有设置时跟随系统

      home: Scaffold(
        appBar: LayoutAppBar(
          backgroundColor: Colors.red,
          title: const Text('Flutter Demo Home Page'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hello, world!',
                style: TextStyle(color: context.colors.error, fontSize: 24),
              ),
              const SizedBox(height: 40),

              // 主题切换按钮
              ElevatedButton.icon(
                onPressed: () => themeManager.toggleThemeMode(),
                icon: Icon(_getThemeIcon()),
                label: Text('当前主题: ${themeManager.themeModeDescription}'),
              ),

              const SizedBox(height: 16),

              // 主题选择按钮组
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: () => themeManager.setLightMode(),
                    child: const Text('亮色'),
                  ),
                  OutlinedButton(
                    onPressed: () => themeManager.setDarkMode(),
                    child: const Text('暗色'),
                  ),
                  OutlinedButton(
                    onPressed: () => themeManager.setSystemMode(),
                    child: const Text('跟随系统'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getThemeIcon() {
    if (themeManager.isFollowingSystem) {
      return Icons.brightness_auto;
    } else if (themeManager.userThemeMode == ThemeMode.light) {
      return Icons.brightness_7;
    } else {
      return Icons.brightness_4;
    }
  }
}
