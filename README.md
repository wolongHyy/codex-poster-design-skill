# Codex 海报设计 Skill

一个可复用的 Codex Agent Skill:在用户提供的海报底模板上嵌入中文文案,输出有设计感、中文不乱码的海报 PNG + JPG。

## 三平台使用说明

### 1. 安装（仅做一次）

把仓库 clone 到本地任意位置；确保本机已安装：

- Node.js 18+（https://nodejs.org）
- Python 3.10+（用于 Pillow 测量模板；若只跑脚本 A 可省略）
- Edge 浏览器（playwright-core 会驱动本机 Edge）

然后安装 Playwright 二进制：

```bash
# Windows (PowerShell)
$env:NODE_PATH="D:codex_uitest
ode_modules"
npm install -g playwright-core
# Linux / macOS
NODE_PATH="$HOME/.codex_uitest/node_modules" npm install -g playwright-core
```

### 2. 一键渲染一张海报

把海报底模板 + 一段文案做成 `input.html`，然后跑：

| 平台       | 命令 |
|------------|------|
| Windows    | `scriptsender_poster.bat input.html output.png 1773 2364` |
| macOS      | `scripts/render_poster.command input.html output.png 1773 2364`（双击也行） |
| Linux      | `bash scripts/render_poster.sh input.html output.png 1773 2364` |

> `<宽> <高>` 是模板像素尺寸，可以用 Pillow 测量：`python -c "from PIL import Image; print(Image.open("template.png").size)"`。

### 3. 在 Codex 里加载

把 `poster-design/` 软链到 `$CODEX_HOME/skills/`（Windows 上用 NTFS junction 也行）：

```bash
# Linux / macOS
ln -s "$PWD" ~/.codex/skills/poster-design
# Windows PowerShell (Admin) 或者用现成的 D:CodexSkillsposter-design
cmd /c mklink /J C:Users.codexskillsposter-design "%CD%"
```


## 适用场景

- 用户提供海报底模板图片和一段文案,要求按模板排版嵌字。
- 电竞/游戏俱乐部宣传海报(如 VOID 电竞"猎杀XX单"、价目表、玩法规则海报)。
- 需要保证中文不出现口字、乱码、缺字的纯文字海报。

## 核心思路

1. 用 Pillow 测量模板,定位文字面板和需要避开的装饰元素。
2. 先按设计审美指南确定主角、色彩、风格语言,再用 HTML + CSS 排版,画布尺寸 = 模板像素尺寸,文字层绝对定位进面板。
3. 用 playwright-core 驱动本机 Edge 无头渲染,输出与模板同尺寸的 PNG。
4. 用 Pillow 转 JPG,再逐项验收(尺寸、乱码、越界、遮挡、审美层级)。

## 目录结构

```text
poster-design/
|-- SKILL.md
|-- agents/openai.yaml
|-- scripts/render_poster.js
`-- references/
    |-- chinese-poster-workflow.md
    `-- design-aesthetics.md
```

## 渲染脚本用法

```powershell
$env:NODE_PATH="D:\codex_uitest\node_modules"
node "D:\CodexSkills\poster-design\scripts\render_poster.js" "<输入.html>" "<输出.png>" 1773 2364
```

详细步骤见 `references/chinese-poster-workflow.md`。
