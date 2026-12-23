# 墨影课表 · 深色主题学习助手（Android / PWA 工程）

<p align="center">
  <a href="https://github.com/Legendbw/moying-schedule/releases/latest/download/app-debug.apk">
    <img alt="Download Android APK" src="https://img.shields.io/badge/Download-Android%20APK-2ea043?style=for-the-badge&logo=android&logoColor=white">
  </a>
</p>

> **安卓用户直接点击上方按钮即可下载安装包（`app-debug.apk`）**，也可以前往 [Releases 页面](https://github.com/Legendbw/moying-schedule/releases/latest) 下载最新版本。

## 核心四大底栏单元
1. **课表**：纯黑 OLED 护眼暗色主题、周视图/日视图切换、当前周次与单双周标识、今日高亮、点击空白快速添课；右上角紧凑 `+` 与 `⋮` 更多菜单收纳 **PDF 课表导入（支持通用格式与正方教务系统网格斜杠格式，含预览与手动修正）**、**手动新增课程** 及 **设置与 JSON 备份导入/导出**。
2. **番茄钟**：圆环大字号倒计时，支持专注 25m / 短休 5m / 长休 15m / 自定义时长（1–120m）、开始/暂停/重置、关联课程或自定义任务、今日与累计番茄数统计（`localStorage` 持久化）以及 Web Audio 提示音/静音开关。
3. **每日待办**：按日期/今日视图管理待办事项，支持新增、编辑、删除、勾选完成、优先级标签（高/中/低）、可选关联课程与截止时间、全部/未完成/已完成筛选、一键清理已完成及顶部完成进度条。
4. **备忘录**：卡片式深色笔记，支持新建、编辑、删除、关键词搜索、置顶/收藏排序、标签与 8 色标记、实时字数与更新时间显示。

所有模块使用独立的 `localStorage` 键进行本地持久化保存（`moying_dark_schedule_v1`、`moying_pomo_v1`、`moying_todos_v1`、`moying_memos_v1`）。

## 最近更新（v1.2.0 问题修复）
- 重写 PDF 课表解析器，新增**正方教务系统（Zhengfang）课表网格斜杠格式**支持（`(1-2节) 周次 / 校区 / 教室 / 教师`），支持同一单元格内多门课程
- 增强周次解析：支持 `5-8周,10-16周` 多段周次、单/双周标注及 `第17周` 这类单周课程
- 按星期表头中点精确划分列边界，修复课程归错星期的问题；自动合并窄单元格导致的换行断词
- 加载官方 CJK CMap 字符映射表，修复未嵌入中文字库（STSong-Light / UniGB-UCS2-H）PDF 无法提取中文的问题，并带离线回退
- 自动保留课程备注（原周次、考试/考查、学分、集合地点/专项班），识别“实践课程 / 其他课程”说明
- 解析失败时给出明确提示，并自动展开“粘贴文本解析 / JSON 导入”备用入口

## 打包为 Android APK（三种方式）

### 方式一：GitHub Actions 云端一键打包（无需本地安装 Android Studio）
1. 在 GitHub 新建仓库，将本工程所有文件上传（包含 `.github/workflows/build-apk.yml`）。
2. 打开仓库的 **Actions** 页面，选择 **Build Android APK** → 点击 **Run workflow**。
3. 构建完成后在任务详情页底部 **Artifacts** 下载 `moying-schedule-debug-apk`，解压得到 `app-debug.apk`。

### 方式二：本地一键脚本打包（需已安装 Node.js 18+、JDK 17、Android SDK）
- **macOS / Linux**：
  ```bash
  chmod +x build_apk.sh
  ./build_apk.sh
  ```
- **Windows**：双击运行 `build_apk.bat`。

构建完成后，APK 位于：`android/app/build/outputs/apk/debug/app-debug.apk`。

### 方式三：手机浏览器直接安装为 PWA（免打包）
将 `www/` 目录部署到任意 HTTPS 静态托管，使用 Android Chrome 打开后点击菜单中的**添加到主屏幕 / 安装应用**即可全屏使用。
