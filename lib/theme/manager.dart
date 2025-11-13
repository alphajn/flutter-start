import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 主题模式管理器
/// 优先使用全局设置，如果没有设置则跟随系统
class ThemeManager extends ChangeNotifier {
  ThemeManager() {
    _loadThemeMode();
  }

  // 用户设置的主题模式（null 表示跟随系统）
  ThemeMode? _userThemeMode;

  /// 获取当前生效的主题模式
  /// 优先使用用户设置，没有设置时返回系统默认
  ThemeMode get themeMode => _userThemeMode ?? ThemeMode.system;

  /// 获取用户设置的主题模式（可能为 null）
  ThemeMode? get userThemeMode => _userThemeMode;

  /// 是否跟随系统主题
  bool get isFollowingSystem => _userThemeMode == null;

  // SharedPreferences 的 key
  static const String _themeModeKey = 'theme_mode';

  /// 加载保存的主题模式
  Future<void> _loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedMode = prefs.getString(_themeModeKey);

      if (savedMode != null) {
        switch (savedMode) {
          case 'light':
            _userThemeMode = ThemeMode.light;
            break;
          case 'dark':
            _userThemeMode = ThemeMode.dark;
            break;
          case 'system':
          default:
            _userThemeMode = null; // 跟随系统
            break;
        }
        notifyListeners();
      }
    } catch (e) {
      debugPrint('加载主题设置失败: $e');
    }
  }

  /// 设置主题模式
  /// [mode] 为 null 表示跟随系统
  Future<void> setThemeMode(ThemeMode? mode) async {
    if (_userThemeMode == mode) return;

    _userThemeMode = mode;
    notifyListeners();

    // 保存到本地存储
    try {
      final prefs = await SharedPreferences.getInstance();

      if (mode == null) {
        // 跟随系统，移除保存的设置
        await prefs.remove(_themeModeKey);
      } else {
        // 保存用户设置
        String modeString;
        switch (mode) {
          case ThemeMode.light:
            modeString = 'light';
            break;
          case ThemeMode.dark:
            modeString = 'dark';
            break;
          case ThemeMode.system:
            modeString = 'system';
            break;
        }
        await prefs.setString(_themeModeKey, modeString);
      }
    } catch (e) {
      debugPrint('保存主题设置失败: $e');
    }
  }

  /// 切换到亮色主题
  Future<void> setLightMode() => setThemeMode(ThemeMode.light);

  /// 切换到暗色主题
  Future<void> setDarkMode() => setThemeMode(ThemeMode.dark);

  /// 切换到跟随系统
  Future<void> setSystemMode() => setThemeMode(null);

  /// 循环切换主题模式：亮色 -> 暗色 -> 跟随系统 -> 亮色
  Future<void> toggleThemeMode() async {
    if (_userThemeMode == null) {
      // 当前跟随系统，切换到亮色
      await setLightMode();
    } else if (_userThemeMode == ThemeMode.light) {
      // 当前亮色，切换到暗色
      await setDarkMode();
    } else {
      // 当前暗色，切换到跟随系统
      await setSystemMode();
    }
  }

  /// 获取当前主题模式的描述文本
  String get themeModeDescription {
    if (_userThemeMode == null) {
      return '跟随系统';
    } else if (_userThemeMode == ThemeMode.light) {
      return '亮色模式';
    } else {
      return '暗色模式';
    }
  }
}
