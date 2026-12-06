# 奶蛋树 NaiDanTree

把 [MochiTree](https://github.com/xjsbx8/mochi-tree) 满树的 64 只麻薯蛙，换成《奶家族谱》里的 **奶蛋**——
一棵真正的「剩蛋树」。单文件 3D 装置页：极光穹顶、黑曜镜面湖、星光夜庭，64 颗奶蛋挂在树上。

![奶蛋树](docs/naidan-tree.jpg)

- **在线看**：`nai-dan-tree.online.html` —— 单文件，贴图与语音全部内联（约 830 KB），双击即开，也适合丢静态托管
- **本地跑**：`python3 -m http.server 8080` → <http://localhost:8080/nai-dan-tree.html>（或双击 `打开预览.command`）
- **原版**：`index.html` 是麻薯蛙版本，未做改动，仍在

## 效果

| 心形模式：64 颗蛋铺满整条曲线 | 9 帧转台（0°–180°，每 22.5° 一帧） |
| --- | --- |
| ![心形](docs/naidan-heart.jpg) | ![转台](docs/naidan-frames.jpg) |

## 角色：从正式图到 9 帧

身体、绿虹膜、凸唇都从《奶家族谱》的 `奶蛋-正式图.jpg` 抠图与量测而来：

- `naidan-body.png`：正式图去背景、抹掉五官后的蛋体
- `naidan-eye.png` / `naidan-mouth.png`：官方眼睛与凸唇的精灵图
- 9 帧转台在运行时按角度合成；**黑瞳仍由 shader 叠加**，所以还能眨眼、跟着鼠标看、戳一下张嘴喊「安迪」

![正式图 vs 生成帧](docs/naidan-face.jpg)

## 交互与语音

戳蛋 / 拎起 / 放下 / 新蛋落树 → 奶蛋「安迪」；多米诺、派对、心形、堆叠、超级爆发 → 奶蛙四句（嘎嘎滴辣虾 / 捧腹大笑 / 猴辣干巴爹 / 卡脚c）。一个通道播放，新的一句打断上一句。

心形模式按实际蛋数铺满整条曲线，进入时自动转向镜头并暂停自转；多多米诺、派对、堆叠、彩虹配色等原版玩法全部保留。

## 运行

```bash
cd naiwa_egg_tree   # 或你的本地目录名
python3 -m http.server 8080
# 奶蛋版：http://localhost:8080/nai-dan-tree.html
# 原版：  http://localhost:8080/index.html
```

首次加载需联网取 three.js r128、MediaPipe Hands、canvas-confetti 三个 CDN 资源；角色贴图与语音都在本仓库内。

## 技术

three.js r128 · Canvas 2D 转台图集 · 自定义 GLSL · Web Audio · MediaPipe Hands

---

## 原版 MochiTree

上游是 [xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree)（MIT）：一棵挂着 64 只麻薯青蛙的 3D 装置艺术页。

![MochiTree](docs/cover.jpg)

- **64 只麻薯青蛙**：9 帧 360° 转台贴图 + 流变着色器，每只都有独立的呼吸、挤压与回弹
- **空间装置**：极光穹顶、黑曜镜面湖、祖母绿星光树与满树玻璃彩球，12 座炉边座椅环绕
- **可玩**：挤料出麻薯、多米诺人浪、派对模式；射线拾取可直接戳肚子、拎起、拖拽
- **配色坞与微光**：左侧色板实时换装，微光滑杆调釉面反光，一键自动演奏
- **纯图标界面**：全站无文案，只有光影与声音反馈
- **可选手势**：接 MediaPipe Hands 用摄像头挥手控制（需 HTTPS 或 localhost）

**本仓库的改动**：新增 `nai-dan-tree.html`（奶蛋版）与其素材；`index.html` 与原版保持一致。

素材来源：《奶家族谱》（图内署名抖音号 70541096760）；「安迪」语音源自《王者荣耀》不知火舞登场台词，**公开发布前请自行确认授权**。

## License

MIT（见 [LICENSE](LICENSE)，保留原作者版权声明）
