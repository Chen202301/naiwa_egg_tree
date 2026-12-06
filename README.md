# MochiTree

一棵挂着 64 只麻薯青蛙的 3D 装置艺术页。单文件 HTML，打开就是极光穹顶、镜面湖与星光夜庭。

![MochiTree](docs/cover.jpg)

## 亮点

- **64 只麻薯青蛙**：9 帧 360° 转台贴图 + 流变着色器，每只都有独立的呼吸、挤压与回弹。
- **空间装置**：three.js 实时渲染极光穹顶、黑曜镜面湖、祖母绿星光树与满树玻璃彩球，12 座炉边座椅环绕。
- **可玩**：挤料出麻薯、多米诺人浪、派对模式；射线拾取可直接戳肚子、拎起、拖拽。
- **配色坞与微光**：左侧色板实时换装，微光滑杆调釉面反光，一键自动演奏。
- **纯图标界面**：全站无文案，只有光影与声音反馈，Web Audio 合成拟音与钢片琴。
- **可选手势**：接 MediaPipe Hands 用摄像头挥手控制（需 HTTPS 或 localhost）。

## 运行

```bash
python3 -m http.server 8080   # 打开 http://localhost:8080
```

首次加载需联网取 three.js、MediaPipe、canvas-confetti 三个 CDN 资源。

## 技术

three.js r128 · Canvas 2D 转台图集 · 自定义 GLSL · Web Audio · MediaPipe Hands

## License

MIT

---

## 奶蛋版（本地二创，`naidan-tree` 分支）

`nai-dan-tree.html` 是把树上的 64 只麻薯蛙换成《奶家族谱》里**奶蛋**的版本：

- **角色**：身体、绿膜、凸唇都从《奶家族谱》的 `奶蛋-正式图.jpg` 抠图与量测而来（`naidan-body.png` / `naidan-eye.png` / `naidan-mouth.png`），9 帧转台在运行时合成，黑瞳仍由 shader 叠加（所以还能眨眼、跟着鼠标看）
- **语音**：奶蛋「安迪」+ 奶蛙四条（`naidan-andy.mp3`、`naiwa-*.mp3`），戳蛋 / 拎起 / 放下 / 落树 / 多米诺 / 派对 / 心形 / 堆叠 / 超级爆发各有触发
- **心形模式**：按实际蛋数铺满整条曲线，进入时自动转向镜头并暂停自转
- **打开方式**：和 `index.html` 用同一个静态服务即可，`python3 -m http.server 8080` 后访问 `http://localhost:8080/nai-dan-tree.html`
- 原版 `index.html` 未改动

素材来源：《奶家族谱》（图内署名抖音号 70541096760）；「安迪」语音源自《王者荣耀》不知火舞登场台词，**公开发布前请自行确认授权**。

### 单文件版 `nai-dan-tree.online.html`

用不着起服务器、也不依赖同目录的图片/音频：角色贴图与 5 条语音全部 base64 内联在这一个 HTML 里（约 830 KB），
双击就能在浏览器打开，也适合直接丢 GitHub Pages / 任何静态托管。

- `nai-dan-tree.html` + 同目录素材：便于改素材、体积小
- `nai-dan-tree.online.html`：一个文件带走，内容一致
