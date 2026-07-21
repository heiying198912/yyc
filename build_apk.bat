@echo off
chcp 65001
cls
echo ==========================================
echo YYC APP 构建脚本
echo ==========================================
echo.

REM 检查 Flutter
where flutter >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未找到 Flutter，请先安装 Flutter SDK
    echo.
    echo 安装步骤：
    echo 1. 访问 https://docs.flutter.dev/get-started/install/windows
    echo 2. 下载 Flutter SDK
    echo 3. 解压到 D:\flutter
    echo 4. 添加环境变量：D:\flutter\bin
    echo.
    pause
    exit /b 1
)

echo [1/4] 检查 Flutter 环境...
flutter doctor --android-licenses

echo.
echo [2/4] 获取依赖...
flutter pub get
if %errorlevel% neq 0 (
    echo [错误] 获取依赖失败
    pause
    exit /b 1
)

echo.
echo [3/4] 构建 APK...
flutter build apk --release
if %errorlevel% neq 0 (
    echo [错误] 构建失败
    pause
    exit /b 1
)

echo.
echo [4/4] 构建完成！
echo.
echo APK 位置：
echo build\app\outputs\flutter-apk\app-release.apk
echo.
echo 安装到手机：
echo 1. 连接手机（开启USB调试）
echo 2. 运行：flutter install
echo.
pause