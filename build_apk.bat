@echo off
chcp 65001 >nul
echo === 墨影课表 Android APK 一键构建脚本 (Windows) ===

where node >nul 2>nul || (echo 错误: 请先安装 Node.js 18+ & pause & exit /b 1)
where java >nul 2>nul || (echo 错误: 请先安装 JDK 17 & pause & exit /b 1)

echo [1/4] 安装 Capacitor 依赖...
call npm install || exit /b 1

if not exist android (
  echo [2/4] 初始化 Android 工程...
  call npx cap add android || exit /b 1
) else (
  echo [2/4] 已存在 android 工程，跳过初始化...
)

echo [3/4] 同步网页资源...
call npx cap sync android || exit /b 1

echo [4/4] 编译 Debug APK...
cd android
call gradlew.bat assembleDebug || exit /b 1

echo.
echo === 构建完成！APK 路径 ===
echo %CD%\app\build\outputs\apk\debug\app-debug.apk
pause
