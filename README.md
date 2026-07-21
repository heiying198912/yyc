# YYC - 社交APP

[![Build YYC APK](https://github.com/你的用户名/yyc/actions/workflows/build.yml/badge.svg)](https://github.com/你的用户名/yyc/actions/workflows/build.yml)

YYC 是一款基于 Flutter 开发的跨平台社交应用，支持 Android 和 iOS。

## ✨ 功能特性

### 核心功能
- ✅ 用户注册/登录
- ✅ 发布图文动态（支持图片、视频、位置）
- ✅ 点赞、评论、分享
- ✅ 实时聊天（文字、语音、位置）
- ✅ 用户关注系统
- ✅ 发现页面（热门话题、推荐用户）
- ✅ 个人资料管理

### 高级功能
- 🎬 **视频播放** - 支持发布和播放视频
- 🎤 **语音消息** - 录制和播放语音
- 📍 **位置分享** - 分享地理位置

## 📱 界面预览

| 启动页 | 登录页 | 首页 |
|--------|--------|------|
| 紫色主题 | 简洁设计 | 动态流 |

| 聊天 | 发现 | 我的 |
|------|------|------|
| 实时消息 | 话题推荐 | 个人中心 |

## 🚀 快速开始

### 方式一：下载 APK 安装（推荐）

1. 访问 [Releases](../../releases) 页面
2. 下载最新的 APK 文件
3. 在手机上安装并运行

### 方式二：自行构建

```bash
# 克隆项目
git clone https://github.com/你的用户名/yyc.git
cd yyc

# 安装依赖
flutter pub get

# 运行调试
flutter run

# 构建发布版
flutter build apk --release
```

## 🛠️ 技术栈

- **Flutter 3.x** - 跨平台 UI 框架
- **Dart** - 编程语言
- **Provider** - 状态管理
- **Dio** - HTTP 客户端
- **Socket.io** - 实时通信
- **video_player** - 视频播放
- **audioplayers** - 音频播放
- **geolocator** - 地理位置

## 📁 项目结构

```
yyc/
├── lib/
│   ├── main.dart                 # 应用入口
│   ├── models/                   # 数据模型
│   │   ├── user.dart
│   │   ├── post.dart
│   │   └── chat.dart
│   ├── screens/                  # 页面
│   │   ├── splash_screen.dart    # 启动页
│   │   ├── login_screen.dart     # 登录
│   │   ├── register_screen.dart  # 注册
│   │   ├── home_screen.dart      # 主页
│   │   ├── feed_screen.dart      # 动态
│   │   ├── chat_list_screen.dart # 消息列表
│   │   ├── chat_room_screen.dart # 聊天室
│   │   ├── discover_screen.dart  # 发现
│   │   ├── profile_screen.dart   # 个人中心
│   │   └── create_post_screen.dart # 发布动态
│   ├── providers/                # 状态管理
│   │   ├── auth_provider.dart
│   │   ├── post_provider.dart
│   │   └── chat_provider.dart
│   ├── services/                 # 服务层
│   │   ├── api_service.dart
│   │   └── navigation_service.dart
│   ├── widgets/                  # 自定义组件
│   │   ├── post_card.dart
│   │   ├── video_player_widget.dart
│   │   ├── voice_message_widget.dart
│   │   ├── voice_recorder.dart
│   │   └── location_widget.dart
│   └── utils/                    # 工具类
│       └── time_util.dart
├── mock_server/                  # 模拟后端
│   ├── server.js
│   └── package.json
├── .github/workflows/            # CI/CD配置
│   └── build.yml
├── pubspec.yaml                  # 依赖配置
└── README.md                     # 项目说明
```

## 🔧 开发环境

### 要求
- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / Xcode
- Android SDK / iOS SDK

### 安装 Flutter

```bash
# Windows
https://docs.flutter.dev/get-started/install/windows

# macOS
https://docs.flutter.dev/get-started/install/macos

# Linux
https://docs.flutter.dev/get-started/install/linux
```

## 📝 配置说明

### 修改 API 地址

编辑 `lib/services/api_service.dart`：

```dart
// 开发环境
baseUrl: 'http://localhost:3000/api',

// 生产环境
baseUrl: 'https://your-api-server.com/api',
```

### 启动模拟服务器

```bash
cd mock_server
npm install
npm start
```

## 📦 构建发布

### Android

```bash
# APK
flutter build apk --release

# App Bundle（上架用）
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

> 需要 Mac 电脑和 Xcode

## 🤝 贡献指南

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 许可证

本项目基于 MIT 许可证开源 - 查看 [LICENSE](LICENSE) 文件了解详情

## 👏 致谢

- [Flutter](https://flutter.dev)
- [Dart](https://dart.dev)
- [Material Design](https://material.io)

---

**YYC** - 连接你我，分享生活