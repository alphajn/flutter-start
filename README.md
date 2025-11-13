# Flutter Project

## 安装

### 环境

- macOS
    1. 安装 Xcode（通过 App Store）
    2. 设置 Xcode 命令行工具：会提醒 Xcode 许可证协议，如果没有请手动执行第三步

    ```bash
        sudo sh -c 'xcode-select -s /Applications/Xcode.app/Contents/Developer && xcodebuild -runFirstLaunch'
    ```
    3. 同意 Xcode 许可协议

    ```bash
        sudo xcodebuild -license accept
    ```
    4. 安装 CocoaPods

    ```bash
        sudo gem install cocoapods
    ```

        1. 使用 Homebrew 安装 `rbenv` 和 `ruby-build`

            ```bash
                 brew install rbenv ruby-build

                rbenv install 3.4.7
                rbenv global 3.4.7

                # ~/.zshrc 中添加
                export PATH="$HOME/.rbenv/bin:$PATH"
                eval "$(rbenv init - zsh)"

                ruby -v
            ```
        2. 重新执行上面的 `sudo gem install cocoapods` 命令
- Android
    配置步骤：https://docs.flutter.cn/platform-integration/android/setup/

    1. 安装 Android Studio（通过官网：https://developer.android.com/studio?hl=zh-cn）

### VSCode 插件

- Flutter: 提供了 Flutter SDK 的所有核心功能，会同步安装 Dart 插件。
- Dart: Flutter 插件的前置依赖。
- Awesome Flutter Snippets: 提供 Flutter 代码片段，提升开发效率。
- Flutter Color: 允许您在代码中预览颜色值。

### 安装 Flutter SDK

1. `Command` + `Shift` + `P`
2. 输入 `Flutter: New Project`
3. VS Code 会提示您在计算机上查找 Flutter SDK。选择“下载 SDK”。**需要翻墙**
4. 选择一个文件夹来存储 Flutter SDK。VS Code 会自动下载并解压缩 SDK。
5. 设置环境变量，在 `~/.zshrc` 文件中添加以下内容：

```bash
    ## Flutter SDK
    # 设置 FLUTTER_HOME（指向 SDK 根目录），并把 flutter 的 bin 加入 PATH
    export FLUTTER_HOME="$HOME/Desktop/my/flutter-sdk"
    export PATH="$FLUTTER_HOME/bin:$PATH"
```

### 检查安装

```bash
flutter --version
dart    --version
```

## Dart 语言资源

https://dart.cn

## Widget

https://docs.flutter.cn/get-started/fundamentals/widgets/

### 布局
https://docs.flutter.cn/development/ui/layout/

### 属性

#### `EdgeInsets`-边距和内边距

设置边距和内边距的类,等同于 css 的 `padding` 和 `marging`，常用的构造函数有：

- `const EdgeInsets.all(double value)`：所有方向的边距或内边距相等。
- `const EdgeInsets.symmetric({double vertical, double horizontal})`：垂直和水平方向的边距或内边距分别设置。
- `const EdgeInsets.only({double left, double top, double right, double bottom})`：单独设置每个方向的边距或内边距。