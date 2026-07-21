# YYC - 快速启动指南

## 方式一：使用模拟服务器（推荐新手）

### 第1步：启动模拟后端

```bash
# 进入模拟服务器目录
cd mock_server

# 安装依赖
npm install

# 启动服务器
npm start
```

看到以下输出表示成功：
```
🚀 模拟服务器运行在 http://localhost:3000

可用接口:
  POST /api/auth/register    - 注册
  POST /api/auth/login       - 登录
  GET  /api/auth/me          - 获取当前用户
  GET  /api/posts/feed       - 动态列表
  POST /api/posts            - 发布动态
  GET  /api/chat/rooms       - 聊天室列表
  GET  /api/chat/rooms/:id   - 消息列表
```

### 第2步：运行 Flutter APP

**新打开一个终端窗口**，然后：

```bash
# 进入项目根目录
cd social_app

# 安装 Flutter 依赖
flutter pub get

# 运行 APP（确保有模拟器或真机连接）
flutter run
```

### 第3步：测试功能

#### 基础功能
1. **注册账号** - 使用任意邮箱和密码
2. **浏览动态** - 查看预置的示例动态
3. **发布动态** - 点击右下角 + 按钮
4. **聊天功能** - 进入消息页面
5. **编辑资料** - 进入我的页面

#### 新增功能
6. **视频播放** - 动态列表中第5条是视频动态
7. **语音消息** - 聊天页面点击麦克风图标
8. **位置分享** - 聊天页面点击位置图标，或发现页面点击位置图标

---

## 方式二：连接你自己的服务器

### 修改 API 地址

编辑 `lib/services/api_service.dart`：

```dart
// 默认使用本地测试服务器，部署时修改为你的服务器地址
// 示例: https://your-api-server.com/v1
baseUrl: 'http://localhost:3000/api',
```

### 你的服务器需要实现这些接口：

#### 认证
- `POST /api/auth/register` - 注册
  - 请求: `{username, email, password}`
  - 响应: `{token, user}`

- `POST /api/auth/login` - 登录
  - 请求: `{email, password}`
  - 响应: `{token, user}`

- `GET /api/auth/me` - 获取当前用户
  - 请求头: `Authorization: Bearer <token>`
  - 响应: `{user}`

#### 动态
- `GET /api/posts/feed?page=1&limit=20` - 动态列表
  - 响应: `{posts: [...], hasMore: boolean}`
  
- `POST /api/posts` - 发布动态
  - 请求: `{content, images, videoUrl, location}`
  - 响应: `{post}`

- `POST /api/posts/:id/like` - 点赞
- `DELETE /api/posts/:id/like` - 取消点赞

#### 聊天
- `GET /api/chat/rooms` - 聊天室列表
  - 响应: `{rooms: [...]}`

- `GET /api/chat/rooms/:id/messages` - 消息列表
  - 响应: `{messages: [...]}`

- `POST /api/chat/rooms/:id/messages` - 发送消息
  - 请求: `{content, type}`
  - type: text, image, video, audio, location
  - 响应: `{message}`

#### 用户
- `GET /api/users/:id` - 用户信息
- `POST /api/users/:id/follow` - 关注
- `DELETE /api/users/:id/follow` - 取消关注

---

## 📱 构建发布版本

### Android APK

```bash
flutter build apk --release
```

APK 文件位置：`build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (上架用)

```bash
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

> 需要 Mac 电脑和 Xcode

---

## 🔧 常见问题

### 1. Flutter 命令找不到？

确保 Flutter SDK 已添加到系统 PATH：
```bash
flutter doctor
```

### 2. 模拟器无法连接？

```bash
# 列出可用设备
flutter devices

# 启动 Android 模拟器
flutter emulators --launch <emulator_id>
```

### 3. 依赖安装失败？

```bash
# 清理并重新安装
flutter clean
flutter pub get
```

### 4. 视频播放黑屏？

确保在 `android/app/src/main/AndroidManifest.xml` 中添加网络权限：
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### 5. 位置功能无法使用？

确保在 `android/app/src/main/AndroidManifest.xml` 中添加位置权限：
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### 6. 语音消息无法播放？

确保在 `android/app/src/main/AndroidManifest.xml` 中添加音频权限：
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### 7. 模拟服务器端口被占用？

```bash
# 修改端口
PORT=3001 npm start

# 同时修改 Flutter 中的 baseUrl
baseUrl: 'http://localhost:3001/api',
```

---

## 📁 项目文件说明

```
social_app/
├── lib/                    # Flutter 源代码
│   ├── main.dart          # 应用入口
│   ├── screens/           # 所有页面（12个）
│   ├── models/            # 数据模型
│   ├── providers/         # 状态管理
│   ├── services/          # API 服务
│   ├── widgets/           # 自定义组件
│   │   ├── video_player_widget.dart    # 视频播放器
│   │   ├── voice_message_widget.dart   # 语音消息
│   │   ├── voice_recorder.dart         # 录音器
│   │   └── location_widget.dart        # 位置组件
│   └── utils/             # 工具类
├── mock_server/           # 模拟后端
│   ├── server.js          # 服务器代码
│   └── package.json       # 依赖配置
├── pubspec.yaml           # Flutter 依赖
├── README.md              # 项目说明
└── START.md              # 本文件
```

---

## 🎯 功能演示

### 视频功能
1. 打开 APP，进入首页动态
2. 滑动到第5条动态，看到视频
3. 点击播放按钮观看视频
4. 点击发布按钮，选择视频图标上传视频

### 语音功能
1. 进入消息页面
2. 点击任意聊天室
3. 点击底部麦克风图标
4. 长按录音，松开发送

### 位置功能
1. 聊天页面点击位置图标
2. 选择"当前位置"或搜索地点
3. 发送位置消息
4. 点击位置消息打开地图

---

## 🚀 下一步

1. ✅ 运行基础版本
2. ✅ 测试视频、语音、位置功能
3. 🔧 自定义主题颜色
4. 🎨 修改 UI 设计
5. 🌐 部署真实后端
6. 📲 发布到应用商店

有问题随时问我！