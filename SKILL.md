---
name: poster-design
description: Design Chinese game/e-sports posters by overlaying text on an existing poster template image using HTML and headless Edge rendering, guaranteeing non-garbled Chinese text. Use when the user provides a poster template or reference image plus text content to fill in, or asks for a designed poster for VOID 电竞 or similar clubs.
metadata:
  short-description: 中文电竞海报设计与无乱码文字嵌入
---

# Poster Design

目标:在用户提供的海报底模板上,把文案嵌入对应位置,输出一张有设计感、中文不乱码的海报(默认 PNG + JPG)。

## 硬性约束

- 中文不乱码:文字用 HTML + UTF-8 渲染,不要用生图模型直接生成中文。系统已有中文字体(幼圆、微软雅黑、黑体、华文行楷、隶书等),可安全使用。
- 保留底模板:只在模板上叠加文字层,不重画、不裁掉原图主要元素。
- 新安装/下载一律放 `D:\`,不要装到 `C:\`。本项目已有的工具路径见下方。
- 最终要给用户明确交代:输出文件、尺寸、验证结果。

## 已有工具(Windows 本机)

- Python 3.12:`D:\python`
- Pillow(图像测量/导出):`D:\py_libs`
- Playwright core(截图):`D:\codex_uitest\node_modules\playwright-core`
- Edge(渲染引擎):`C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`

## 工作流程

1. 读取模板:用 Pillow 拿尺寸,用颜色采样找目标文字面板的精确像素边界,再裁一块放大看,确认哪里放字、哪里是装饰(图钉/徽章/图标)不能压。
2. 定设计方向:先决定主角、色彩、风格语言(见下方"设计审美"),再写 HTML。
3. 写 HTML:画布设成模板像素尺寸,模板图按原尺寸做背景;文字层用绝对定位放进测量好的面板内。用系统字体做有设计感的排版(圆体做标题/价格,黑体做正文,奶油色文字配深色描边,绿色点缀贴合模板)。
4. 渲染 PNG:用 `scripts/render_poster.js`(playwright-core + Edge,DPR=1,等待字体和图片加载)输出与模板同尺寸的 PNG。
5. 导出 JPG:用 Pillow 转 JPG(quality≈94)。
6. 验证:打开成品图,检查尺寸、中文无乱码、文字不越界、不压装饰,并按审美验收(主角一眼可见、层级清晰、风格统一);必要时调字号/行距后重新渲染。

详细步骤、测量代码片段和排版设计清单见 [references/chinese-poster-workflow.md](references/chinese-poster-workflow.md)。

## 设计审美

写 HTML 前先做三个决定:主角、色彩、风格语言。

- 主角:一张海报只有一个主角。价目海报是价格数字,活动海报是活动名;其余信息按重要度缩小。
- 色彩:从模板提取主色;深底用奶油白/浅金正文,强调色只选 1 个(如模板里的绿色),避免彩虹色和单色调。
- 风格:识别模板是电竞硬朗、动漫可爱还是商务简洁,所有新增元素向模板风格靠拢。

排版原则:清晰层级 > 对齐 > 留白 > 克制装饰。避免文字压装饰、溢出面板、对比不足、默认感。

完整审美原则、独特设计技法、字体字号层级和败笔清单见 [references/design-aesthetics.md](references/design-aesthetics.md)。

## 渲染脚本用法

```powershell
$env:NODE_PATH="D:\codex_uitest\node_modules"
node "D:\CodexSkills\poster-design\scripts\render_poster.js" "<输入.html>" "<输出.png>" [宽 高]
```
