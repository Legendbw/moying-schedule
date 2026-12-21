# 墨影课表 · 深色主题 PDF 导入课程表（Android / PWA 工程）

<p align="center">
  <a href="https://github.com/Legendbw/moying-schedule/releases/latest/download/app-debug.apk">
    <img alt="Download Android APK" src="https://img.shields.io/badge/Download-Android%20APK-2ea043?style=for-the-badge&logo=android&logoColor=white">
  </a>
</p>

> **安卓用户直接点击上方按钮即可下载安装包（`app-debug.apk`）**，也可以前往 [Releases 页面](https://github.com/Legendbw/moying-schedule/releases/latest) 下载最新版本。

## 功能特性
- **纯黑 OLED 护眼暗色主题**：深炭黑底色、高对比度文字、柔和主题色课程卡片区分不同科目，专为手机竖屏优化。
- **周视图 / 日视图双模式**：支持周一至周日切换、节次与时间段标注、当前周次显示与切换、单双周标识、今日高亮、隐藏/显示周末与非本周课程。
- **PDF 课表导入**：浏览器/WebView 内直接解析文字型 PDF（支持表格坐标识别与按行文本匹配），并提供**导入预览、勾选与手动修正确认**后再写入课表；同时提供**粘贴文本解析**与**示例识别结果**入口。
- **完整课程管理**：新增、编辑、删除、冲突提示、自定义主题色与备注，自动本地持久化保存（`localStorage`）。
- **实用工具**：JSON 导出/导入备份、自定义 1–12 节时间段、恢复示例课表与清空课程。

## 打包为 Android APK（三种方式）

### 方式一：GitHub Actions 云端一键打包（无需本地安装 Android Studio）
1. 在 GitHub 新建仓库，将本工程所有文件上传（包含 `.github/workflows/build-apk.yml`）。
2. 打开仓库的 **Actions** 页面，选择 **Build Android APK** → 点击 **Run workflow**。
3. 等待约 3–5 分钟构建完成后，在任务详情页底部 **Artifacts** 下载 `moying-schedule-debug-apk`，解压即可得到可安装的 `app-debug.apk`。

### 方式二：本地一键脚本打包（需已安装 Node.js 18+、JDK 17、Android SDK）
- **macOS / Linux**：
  ```bash
  chmod +x build_apk.sh
  ./build_apk.sh
  ```
- **Windows**：
  双击运行 `build_apk.bat` 即可。

构建完成后，APK 位于：`android/app/build/outputs/apk/debug/app-debug.apk`。

> **提示**：如果你需要在完全无网的 Android WebView 中解析 PDF，可将 `pdf.min.js` 与 `pdf.worker.min.js`（版本 `3.11.174`）下载至 `www/vendor/` 目录，并将 `www/index.html` 中的 CDN 引用替换为本地路径后重新执行 `npx cap sync android`。

### 方式三：手机浏览器直接安装为 PWA（免打包）
1. 将 `www/` 目录部署到任意静态 HTTPS 托管（如 GitHub Pages / Cloudflare Pages / Vercel）。
2. 使用 Android Chrome 打开页面 → 右上角菜单 → **添加到主屏幕 / 安装应用**，即可获得接近原生全屏的深色课程表体验。
