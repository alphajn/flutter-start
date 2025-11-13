import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // 该 Widget 是应用程序的根节点。
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // 这是应用的主题配置。
        //
        // 试试这个：使用 "flutter run" 运行应用，你会看到应用工具栏为紫色。
        // 在不退出应用的情况下，将下面 colorScheme 的 seedColor 改为 Colors.green，
        // 然后执行热重载（保存修改或在支持的 IDE 点击热重载按钮，或在命令行运行时按 "r"）。
        //
        // 注意：计数器不会重置为 0；热重载不会丢失应用状态。要重置状态请使用热重启（hot restart）。
        //
        // 这对代码也适用，不只是值：大多数代码修改可以通过热重载测试。
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // 该 Widget 是应用的主页。它是有状态的（stateful），意味着它有一个
  // State 对象（在下面定义），该对象包含会影响显示的字段。

  // 这个类是 state 的配置。它保存了来自父组件（在本例中是 App）的值（例如 title），
  // 并在 State 的 build 方法中使用。Widget 子类中的字段通常都标记为 "final"。

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // 调用 setState 告诉 Flutter 框架此 State 有所更改，进而重新运行下面的 build 方法，
      // 以便界面反映更新后的值。如果我们更改了 _counter 但没有调用 setState()，
      // build 方法不会被再次调用，因此界面看起来不会有变化。
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 每次调用 setState（例如上面的 _incrementCounter）时都会重新运行此方法。
    // Flutter 框架对此作了优化，使得重新运行 build 方法很快，因此你可以直接重建
    // 需要更新的部分，而不必逐个修改 widget 实例。
    return Scaffold(
      appBar: AppBar(
        // 试试这个：将这里的颜色改为一个具体的颜色（例如 Colors.amber），
        // 然后触发热重载，你会看到 AppBar 的颜色改变而其他颜色保持不变。
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center 是一个布局型 Widget。它接受一个子 Widget 并将其放置在父容器中间。
        child: Column(
          // Column 也是一个布局型 Widget。它接受一个子 Widget 列表并垂直排列它们。
          // 默认情况下，Column 会在水平方向上根据子项调整自身大小，并尝试填满父容器的高度。
          //
          // Column 提供多种属性以控制自身的尺寸和子项的位置。这里我们使用
          // mainAxisAlignment 将子项在垂直方向上居中；由于 Column 是垂直排列，
          // 因此主轴是垂直方向（交叉轴是水平方向）。
          //
          // 试试这个：启用 "debug painting"（在 IDE 中选择 "Toggle Debug Paint"，
          // 或在控制台按 "p"），可以看到每个 widget 的线框。
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // 这个尾随逗号可以让构建方法的自动格式化更整齐。
    );
  }
}
