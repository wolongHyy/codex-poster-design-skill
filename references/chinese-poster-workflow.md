# 中文海报设计工作流(详细版)

这套流程来自 VOID 电竞"猎杀嘉豪单"海报的制作过程,适用于"给底模板 + 文案 -> 出设计海报"的任务。

## 1. 测量模板

用 Pillow 读模板尺寸,并精确定位文字面板。面板内部往往不是纯色,不要只靠肉眼估算。

```python
import sys
sys.path.insert(0, r"D:\py_libs")
from PIL import Image

im = Image.open(r"<模板.png>").convert("RGB")
W, H = im.size
px = im.load()

# 示例:找深红色面板内部填充的包围盒
# 先采样面板中心,得到真实填充色,再按该色微调范围
def fill(x, y):
    r, g, b = px[x, y]
    return 135 <= r <= 160 and 95 <= g <= 120 and 82 <= b <= 108

rows = []
for y in range(900, 1800, 2):
    best = cur = bx = 0
    for x in range(0, W):
        if fill(x, y):
            cur += 1
            if cur > best:
                best = cur
                bx = x - cur + 1
        else:
            cur = 0
    if best > 900:
        rows.append((y, bx, best))

ys = [r[0] for r in rows]
print("fill rows y:", min(ys), max(ys))
```

拿到面板边界后,裁一小块放大确认文字区,并单独检测模板上的装饰元素(徽章、图钉、角标图标),文字范围要避开它们。

## 2. 写 HTML

画布固定为模板像素尺寸,模板图按原尺寸铺底,文字用绝对定位放上面:

```css
html, body { width: 1773px; height: 2364px; }
.poster {
  position: relative;
  width: 1773px;
  height: 2364px;
  background-image: url("模板.png");
  background-size: 1773px 2364px;
}
.board {
  position: absolute;
  left: <面板x>;
  top: <面板y>;
  width: <面板宽>;
  height: <面板高>;
  padding: 30px 168px 26px 46px; /* 右内边距留出角标 */
}
```

要点:

- 必须 `<meta charset="utf-8">`,文件用 UTF-8 保存,中文才不会乱码。
- 面板填充色偏灰褐时,用奶油色 `#fdf6e6` 系文字 + 深棕/深绿描边,对比度最稳;绿色 `#7cb342` 系作点缀,贴合电竞模板。
- 标题/价格用 `font-family: "幼圆", "YouYuan", ...` 做出圆润动漫感,正文用微软雅黑;价格数字加 `text-shadow` 多层硬描边模拟模板描边字。
- 长文案(说明/细则)按需求居中或左对齐;`text-align: center` 只对行内生效,若用 flex column 记得同时 `align-items: center`。
- 海报最下方要放"最终解释权归VOID俱乐部所有"这类声明时,先确认底部是深色山景且避开角落图标,再用全宽 flex 居中。
- 文案行数多时先估算高度:字号 × 行高 × 行数,再与面板高度对比,避免溢出。

## 3. 渲染与导出

渲染 PNG(必须设置 `NODE_PATH`,脚本在 `scripts/render_poster.js`):

```powershell
$env:NODE_PATH="D:\codex_uitest\node_modules"
node "D:\CodexSkills\poster-design\scripts\render_poster.js" "<输入.html>" "<输出.png>" 1773 2364
```

转 JPG:

```python
import sys
sys.path.insert(0, r"D:\py_libs")
from PIL import Image
im = Image.open(r"<输出.png>").convert("RGB")
im.save(r"<输出.jpg>", "JPEG", quality=94, optimize=True)
```

## 4. 验收清单

- 输出尺寸与模板一致(例如 1773×2364)。
- 中文全部正常,无口字、无乱码、无缺字。
- 文字完整落在面板内,没有超出边界、没有压住模板装饰元素。
- 用户要求居中的段落确实居中,要求放大的声明确实放大。
- 同时给出 PNG 和 JPG 两个文件路径。
