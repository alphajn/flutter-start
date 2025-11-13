# 主题管理系统使用指南

## 📋 功能特性

✅ **优先级机制**：全局设置 > 系统默认
- 用户设置了主题模式 → 使用用户设置
- 用户未设置主题模式 → 跟随系统

✅ **持久化存储**：使用 SharedPreferences 保存用户偏好，应用重启后保持

✅ **三种主题模式**：
- 亮色模式 (Light)
- 暗色模式 (Dark)
- 跟随系统 (System)

## 🚀 快速开始

### 1. 基本使用

在 `main.dart` 中已经设置好了全局主题管理器：

```dart
import 'package:start/styles/theme_manager.dart';

// 全局主题管理器实例
final themeManager = ThemeManager();
```

### 2. 在 MaterialApp 中使用

```dart
MaterialApp(
  theme: AppTheme.lightTheme,        // 亮色主题
  darkTheme: AppTheme.darkTheme,     // 暗色主题
  themeMode: themeManager.themeMode, // 优先使用全局设置
)
```

### 3. 切换主题模式

#### 方式一：手动选择特定模式

```dart
// 切换到亮色模式
await themeManager.setLightMode();

// 切换到暗色模式
await themeManager.setDarkMode();

// 切换到跟随系统
await themeManager.setSystemMode();
```

#### 方式二：循环切换

```dart
// 循环切换：亮色 → 暗色 → 跟随系统 → 亮色
await themeManager.toggleThemeMode();
```

#### 方式三：直接设置

```dart
// null 表示跟随系统
await themeManager.setThemeMode(ThemeMode.light);
await themeManager.setThemeMode(ThemeMode.dark);
await themeManager.setThemeMode(null); // 跟随系统
```

### 4. 监听主题变化

在 StatefulWidget 中监听主题变化：

```dart
class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    super.initState();
    themeManager.addListener(_onThemeChanged);
  }

  @override
  void dispose() {
    themeManager.removeListener(_onThemeChanged);
    super.dispose();
  }

  void _onThemeChanged() {
    setState(() {
      // 主题已更改，重建界面
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text('当前主题: ${themeManager.themeModeDescription}');
  }
}
```

### 5. 获取主题状态

```dart
// 获取当前生效的主题模式
ThemeMode currentMode = themeManager.themeMode;

// 获取用户设置的主题模式（可能为 null）
ThemeMode? userMode = themeManager.userThemeMode;

// 是否跟随系统
bool isFollowingSystem = themeManager.isFollowingSystem;

// 获取主题描述文本
String description = themeManager.themeModeDescription;
// 返回: "亮色模式" | "暗色模式" | "跟随系统"
```

## 💡 使用示例

### 示例 1：主题切换按钮

```dart
ElevatedButton.icon(
  onPressed: () => themeManager.toggleThemeMode(),
  icon: Icon(Icons.brightness_6),
  label: Text('切换主题: ${themeManager.themeModeDescription}'),
)
```

### 示例 2：主题选择器

```dart
SegmentedButton<ThemeMode?>(
  segments: const [
    ButtonSegment(
      value: ThemeMode.light,
      label: Text('亮色'),
      icon: Icon(Icons.brightness_7),
    ),
    ButtonSegment(
      value: ThemeMode.dark,
      label: Text('暗色'),
      icon: Icon(Icons.brightness_4),
    ),
    ButtonSegment(
      value: null,
      label: Text('系统'),
      icon: Icon(Icons.brightness_auto),
    ),
  ],
  selected: {themeManager.userThemeMode},
  onSelectionChanged: (Set<ThemeMode?> selection) {
    themeManager.setThemeMode(selection.first);
  },
)
```

### 示例 3：设置页面中的主题开关

```dart
ListTile(
  leading: Icon(Icons.palette),
  title: Text('外观'),
  subtitle: Text(themeManager.themeModeDescription),
  onTap: () {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('选择主题'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile(
              title: Text('亮色模式'),
              value: ThemeMode.light,
              groupValue: themeManager.userThemeMode ?? ThemeMode.system,
              onChanged: (value) {
                themeManager.setLightMode();
                Navigator.pop(context);
              },
            ),
            RadioListTile(
              title: Text('暗色模式'),
              value: ThemeMode.dark,
              groupValue: themeManager.userThemeMode ?? ThemeMode.system,
              onChanged: (value) {
                themeManager.setDarkMode();
                Navigator.pop(context);
              },
            ),
            RadioListTile(
              title: Text('跟随系统'),
              value: ThemeMode.system,
              groupValue: themeManager.userThemeMode ?? ThemeMode.system,
              onChanged: (value) {
                themeManager.setSystemMode();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  },
)
```

## 🔧 工作原理

1. **初始化**：
   - `ThemeManager` 创建时自动从 SharedPreferences 加载用户保存的主题设置
   - 如果没有保存的设置，`userThemeMode` 为 `null`

2. **优先级判断**：
   ```dart
   ThemeMode get themeMode => _userThemeMode ?? ThemeMode.system;
   ```
   - 如果 `_userThemeMode` 不为 null，使用用户设置
   - 如果 `_userThemeMode` 为 null，返回 `ThemeMode.system`（跟随系统）

3. **持久化**：
   - 用户更改主题时，自动保存到 SharedPreferences
   - 设置为"跟随系统"时，移除保存的设置（设为 null）

4. **通知机制**：
   - 主题变化时通过 `ChangeNotifier` 通知所有监听者
   - App 收到通知后调用 `setState()` 重建界面

## 📝 注意事项

1. **全局单例**：`themeManager` 是全局单例，在整个应用中共享

2. **异步操作**：所有设置主题的方法都是异步的（需要保存到本地）
   ```dart
   await themeManager.setLightMode(); // 建议加 await
   ```

3. **跟随系统**：设置为 `null` 或调用 `setSystemMode()` 表示跟随系统

4. **内存管理**：记得在 `dispose()` 中移除监听器，避免内存泄漏

## 🎯 最佳实践

1. **在应用启动时初始化**：
   ```dart
   void main() {
     WidgetsFlutterBinding.ensureInitialized();
     runApp(const App());
   }
   ```

2. **使用 FutureBuilder 等待加载**：
   如果需要确保主题加载完成后再显示界面，可以使用 FutureBuilder

3. **提供明确的 UI 反馈**：
   切换主题时显示当前状态，让用户知道当前使用的是什么主题

4. **保持一致性**：
   在整个应用中使用 `Theme.of(context)` 获取主题颜色，确保主题切换时所有组件都会更新
