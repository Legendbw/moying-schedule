#!/usr/bin/env bash
set -euo pipefail

echo "=== 墨影课表 Android APK 一键构建脚本 ==="
command -v node >/dev/null 2>&1 || { echo "错误: 请先安装 Node.js (建议 18+)"; exit 1; }
command -v java >/dev/null 2>&1 || { echo "错误: 请先安装 JDK 17"; exit 1; }

if [ -z "${ANDROID_HOME:-}" ] && [ -z "${ANDROID_SDK_ROOT:-}" ]; then
  echo "提示: 未检测到 ANDROID_HOME/ANDROID_SDK_ROOT，请确保已安装 Android Studio / SDK。"
fi

echo "[1/4] 安装 Capacitor 依赖..."
npm install

if [ ! -d "android" ]; then
  echo "[2/4] 初始化 Android 工程..."
  npx cap add android
else
  echo "[2/4] 已存在 android 工程，跳过初始化..."
fi

echo "[3/4] 同步网页资源到 Android 工程..."
npx cap sync android

echo "[4/4] 编译 Debug APK..."
cd android
chmod +x gradlew
./gradlew assembleDebug

echo ""
echo "=== 构建完成！APK 输出路径 ==="
echo "$(pwd)/app/build/outputs/apk/debug/app-debug.apk"
