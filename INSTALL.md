# YYC - 安装到手机指南

## 方法一：使用 GitHub Actions 自动构建（最简单）

### 步骤1：创建 GitHub 仓库
1. 访问 https://github.com/new
2. 创建新仓库（如 `social-app`）
3. 不要初始化 README

### 步骤2：上传代码
```bash
# 在项目目录中执行
cd social_app
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/你的用户名/social-app.git
git push -u origin main
```

### 步骤3：触发构建
1. 访问你的 GitHub 仓库
2. 点击 Actions 标签
3. 点击 "Build APK" 工作流
4. 点击 "Run workflow"

### 步骤4：下载 APK
1. 等待构建完成（约5-10分钟）
2. 点击最新的 workflow 运行记录
3. 在 Artifacts 部分下载 `release-apk`
4. 解压下载的文件，得到 `app-release.apk`

### 步骤5：安装到手机
1. 将 APK 文件传输到手机
2. 在手机上点击 APK 文件
3. 允许安装未知来源应用
4. 完成安装

---

## 方法二：本地安装 Flutter 构建

### 步骤1：安装 Flutter

#### 1.1 下载 Flutter SDK
访问 https://docs.flutter.dev/get-started/install/windows

或直接下载：
```
https://storage.flutter-io.cn/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip
```

#### 1.2 解压到 D 盘
```
D:\flutter
```

#### 1.3 配置环境变量
1. 右键"此电脑" → 属性 → 高级系统设置
2. 点击"环境变量"
3. 在"系统变量"中找到 `Path`，点击编辑
4. 点击新建，添加：`D:\flutter\bin`
5. 点击确定保存

#### 1.4 配置国内镜像（加速下载）
在环境变量中添加：
- `PUB_HOSTED_URL` = `https://pub.flutter-io.cn`
- `FLUTTER_STORAGE_BASE_URL` = `https://storage.flutter-io.cn`

#### 1.5 验证安装
打开新的命令提示符，运行：
```bash
flutter doctor
```

### 步骤2：安装 Android Studio

1. 下载 https://developer.android.com/studio
2. 运行安装程序
3. 安装时勾选：
   - ✅ Android SDK
   - ✅ Android SDK Platform
   - ✅ Android Virtual Device

### 步骤3：配置 Android SDK

1. 打开 Android Studio
2. 点击 More Actions → SDK Manager
3. 安装以下组件：
   - Android SDK Platform 33 或更高
   - Android SDK Build-Tools
   - Android Emulator
   - Android SDK Platform-Tools

### 步骤4：构建 APK

```bash
# 进入项目目录
cd social_app

# 获取依赖
flutter pub get

# 构建发布版 APK
flutter build apk --release
```

构建完成后，APK 文件位置：
```
build/app/outputs/flutter-apk/app-release.apk
```

### 步骤5：安装到手机

#### 方式A：通过 USB
1. 开启手机开发者模式
   - 设置 → 关于手机 → 连续点击版本号7次
2. 开启 USB 调试
   - 设置 → 开发者选项 → USB 调试
3. 连接手机到电脑
4. 运行：
```bash
flutter install
```

#### 方式B：传输 APK
1. 将 APK 文件发送到手机（微信、QQ、邮件等）
2. 在手机上点击安装
3. 允许安装未知来源应用

---

## 方法三：使用在线 Flutter 构建服务

### 使用 Flutter Online Builder

访问以下在线服务，上传代码即可构建：

1. **Codemagic** (https://codemagic.io)
   - 免费构建 Flutter 应用
   - 支持自动发布到应用商店

2. **Appcircle** (https://appcircle.io)
   - 支持 Flutter 构建
   - 每月有免费额度

---

## 🔧 常见问题

### 1. 安装时提示"未知来源"

**解决：**
- 设置 → 安全 → 允许安装未知来源应用
- 或点击"设置"按钮，开启允许

### 2. 安装后无法打开

**解决：**
- 检查是否允许网络权限
- 检查是否允许存储权限
- 重新安装试试

### 3. 构建失败

**解决：**
```bash
# 清理并重新构建
flutter clean
flutter pub get
flutter build apk --release
```

### 4. 手机连接电脑后无法识别

**解决：**
- 安装手机驱动
- 更换 USB 线
- 更换 USB 接口
- 检查是否开启 USB 调试

---

## 📋 快速检查清单

- [ ] Flutter SDK 已安装
- [ ] 环境变量已配置
- [ ] Android Studio 已安装
- [ ] Android SDK 已配置
- [ ] 手机已开启开发者模式
- [ ] 手机已开启 USB 调试
- [ ] 手机已连接电脑

---

## 🎯 下一步

1. ✅ 安装 APP 到手机
2. 🔧 测试所有功能
3. 🎨 修改 APP 名称和图标
4. 🌐 连接真实服务器
5. 📲 发布到应用商店

有问题随时问我！