# 推送到你自己的 GitHub 仓库

## 当前状态

```
分支：naidan-tree（基于 xjsbx8/mochi-tree 的 main）
标签：v1.0-naidan
origin：https://github.com/xjsbx8/mochi-tree.git   ← 原作者仓库，别动它
提交：
  5f0875b  feat: 奶蛋版页面 nai-dan-tree.html
  6319769  feat: 满树彩球与新配色坞版本   ← 本分支的基点
```

## 第 1 步：在 GitHub 建一个空仓库

网页上新建仓库，**不要勾选** "Add a README / .gitignore / License"，保持全空。
名字随意，例如 `naidan-tree`。

## 第 2 步：加一个属于你自己的 remote

```bash
cd ~/Desktop/剩蛋树/mochi-tree
git remote add mine https://github.com/<你的用户名>/<仓库名>.git
```

> `origin` 保留指向原作者（以后想同步上游还能用），你的仓库用 `mine`。

## 第 3 步：推送

```bash
git push -u mine naidan-tree      # 你的奶蛋版分支
git push -u mine main             # 原版主线（可选，想保留完整工程就推）
git push mine --tags              # 标签 v1.0-naidan
```

推完在 GitHub 上把默认分支切成 `naidan-tree`（仓库 Settings → Branches → Default branch），
打开仓库首页看到的就是奶蛋版工程；想看效果可以直接启用 GitHub Pages
（Settings → Pages → Source: Deploy from a branch → `naidan-tree` / `root`），
然后访问 `https://<用户名>.github.io/<仓库名>/nai-dan-tree.html`。

## 改提交署名

现在本地署名为占位值 `wzq <wzq@users.noreply.github.com>`，推送前建议改成你自己的：

```bash
git config user.name "你的名字"
git config user.email "你的 GitHub 邮箱（或 <ID>+<用户名>@users.noreply.github.com）"
git commit --amend --reset-author --no-edit
git tag -f -a v1.0-naidan -m "奶蛋版 v1.0：官方图的角色 + 图鉴语音 + 心形修正"
```

> 这次提交只有一个，amend 一下就干净了。推送之后就别再 amend 了。

## 想同步原作者后续更新

原作者已经又往前推了两个提交（ATELIER IV 版本，改了 `index.html`）。
奶蛋版是在旧版 `index.html` 基础上做的独立文件，不会冲突，但想跟上新版要重做一次移植：

```bash
git fetch origin
git rebase origin/main          # 只是跟上历史，不会自动把奶蛋改动搬进新 index.html
```

如果确实要跟新版，告诉我，我按新 `index.html` 重新做一遍奶蛋补丁。

## 版权提醒（重要）

- 工程本体来自 [xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree)（MIT），`LICENSE` 已保留，发布时请保留署名。
- `naidan-andy.mp3`、`naiwa-*.mp3` 来自《奶家族谱》素材，其中「安迪」源自《王者荣耀》不知火舞登场台词。
  **公开仓库不建议直接上传这些音频**。两个选择：
  ```bash
  # 选项 A：留本地、不进公开仓库
  git rm --cached naidan-andy.mp3 naiwa-*.mp3
  echo "naidan-andy.mp3" >> .gitignore
  echo "naiwa-*.mp3" >> .gitignore
  git commit -m "chore: 语音素材本地保留，不随仓库公开"
  ```
  - 选项 B：换成你自己录的/自制音效，文件名不变，页面代码不用改。
- 页面在音频缺失时会退回合成的「啵」声（`playVoice` 有兜底），不会报错。
