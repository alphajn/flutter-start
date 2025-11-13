// 这是一个基本的 Flutter 小部件测试。
//
// 在测试中与 Widget 交互时，可以使用 flutter_test 包中的 WidgetTester 工具。
// 例如，你可以发送点击和滚动手势。你也可以使用 WidgetTester 在 Widget 树中查找子 Widget、
// 读取文本，并验证 Widget 属性的值是否正确。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:start/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
