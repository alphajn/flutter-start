import 'package:flutter/material.dart';
import 'package:start/theme/config.dart';

// 自定义 AppBar 组件
class LayoutAppBar extends StatelessWidget implements PreferredSizeWidget {
  const LayoutAppBar({super.key, this.backgroundColor, this.title});

  final Color? backgroundColor;
  final Widget? title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppBar(
      // 试试这个：将这里的颜色改为一个具体的颜色（例如 Colors.amber），
      // 然后触发热重载，你会看到 AppBar 的颜色改变而其他颜色保持不变。
      backgroundColor: colors.primary,
      // Here we take the value from the MyHomePage object that was created by
      // the App.build method, and use it to set our appbar title.
      title: Text(title is Text ? (title as Text).data ?? '' : ''),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}
