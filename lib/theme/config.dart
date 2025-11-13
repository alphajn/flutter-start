import 'package:flutter/material.dart';

// ============================================================================
// 自定义颜色扩展
// ============================================================================

/// 自定义主题颜色
///
/// 提供项目特定的语义化颜色，在亮色和暗色主题中通用
class CustomColors extends ThemeExtension<CustomColors> {
  /// 品牌主色
  final Color primary;

  /// 成功色
  final Color success;

  /// 警告色
  final Color warning;

  /// 蓝色
  final Color blue;

  /// 错误色
  final Color error;

  const CustomColors({
    required this.primary,
    required this.success,
    required this.warning,
    required this.blue,
    required this.error,
  });

  @override
  CustomColors copyWith({
    Color? primary,
    Color? success,
    Color? warning,
    Color? blue,
    Color? error,
  }) {
    return CustomColors(
      primary: primary ?? this.primary,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      blue: blue ?? this.blue,
      error: error ?? this.error,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      primary: Color.lerp(primary, other.primary, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

// ============================================================================
// BuildContext 扩展
// ============================================================================

/// 快速访问自定义颜色
///
/// **使用示例：**
/// ```dart
/// Text('成功', style: TextStyle(color: context.colors.success))
/// ```
extension ThemeExtensions on BuildContext {
  CustomColors get colors {
    // 从主题中获取自定义颜色，如果未注册则使用默认值
    return Theme.of(this).extension<CustomColors>() ??
        ThemeConfig._customColors;
  }
}

// ============================================================================
// 主题配置
// ============================================================================

/// 应用主题配置中心
class ThemeConfig {
  // 私有构造函数，防止实例化
  ThemeConfig._();

  // 颜色定义（亮暗主题通用）
  static const _primary = Color(0xFF1E88E5); // 蓝色
  static const _success = Color(0xFF43A047); // 绿色
  static const _warning = Color(0xFFFB8C00); // 橙色
  static const _blue = Color(0xFF1976D2); // 深蓝
  static const _error = Color(0xFFE53935); // 红色

  // 自定义颜色实例
  static const _customColors = CustomColors(
    primary: _primary,
    success: _success,
    warning: _warning,
    blue: _blue,
    error: _error,
  );

  /// 亮色主题
  static final lightTheme = _buildTheme(Brightness.light);

  /// 暗色主题
  static final darkTheme = _buildTheme(Brightness.dark);

  /// 构建主题（减少重复代码）
  static ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primary,
        brightness: brightness,
        error: _error,
      ),
      extensions: const <ThemeExtension<dynamic>>[_customColors],
    );
  }
}
