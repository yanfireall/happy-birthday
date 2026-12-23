# Happy_birthday —— 两份生日祝福合并项目

把两个开源生日网页串成一站：第一页看完点 Next 进入第二页。

- 第一页：shibobo/happybirthday（爱心树生长动画 + 打字机情话）
  源码：https://github.com/shibobo/happybirthday
- 第二页：ayusharma/birthday（灯泡、气球、蛋糕、蜡烛交互动画 + 背景音乐）
  源码：https://github.com/ayusharma/birthday

## 公网访问地址（永久，无需开电脑）

**https://yanfireall.github.io/happy-birthday/**

2026-12-23 通过 GitHub Pages 发布，仓库 https://github.com/yanfireall/happy-birthday （公开）。
页面全部静态、资源全部相对路径，因此放在子路径下也能正常互相跳转。更新网页时把改动同步到仓库即可，Pages 会自动重新发布。

本机隧道（serveo）已非必需：只在需要「改完立刻看效果、又不想提交」时临时启动。

### 不被搜索引擎收录
- 根目录 `robots.txt`：`User-agent: *` + `Disallow: /`
- 第一页、第二页 `<head>` 里都加了 `<meta name="robots" content="noindex, nofollow, noarchive, nosnippet">` 和 `googlebot` 同款
- 链接照常能发给指定的人打开，只是搜索引擎不会收录。已收录过的老结果不会自动消失，需要到百度/必应/Google 的站长后台提交删除，或在结果页点「投诉快照」。

## 本地改代码 + 推送（Git 已装好）

| 项目 | 值 |
| --- | --- |
| Git 版本与位置 | 2.56.1，`D:\Software\Git`（`D:\Software\Git\cmd` 已加入用户 PATH） |
| 本仓库 | `D:\Download\Happy_birthday` 已绑定远端 `git@github.com:yanfireall/happy-birthday.git` |
| 认证方式 | SSH 免密，密钥 `C:\Users\Administrator\.ssh\id_ed25519`，已加入 GitHub 账号 |
| 提交身份 | `yanfireall` / `yanfireall@users.noreply.github.com` |

改完代码后任选一种：

1. 双击 `推送更新.bat`（一条龙 add + commit + push，可带提交说明：`推送更新.bat "改标题"`）
2. 新开一个 PowerShell 窗口，执行：

       cd D:\Download\Happy_birthday
       git add -A
       git commit -m "改了什么"
       git push

推送成功后 GitHub Pages 约 30–60 秒自动重新构建，刷新线上地址即可看到新内容（浏览器可能缓存，强制刷新 Ctrl+F5）。

想在推送前本地看效果：先起本地服务 `npx http-server . -p 8081 -a 0.0.0.0 -c-1`，再打开 http://127.0.0.1:8081 。

## 目录结构

    D:\Download\Happy_birthday\
    ├─ index.html            第一页（shibobo），页面右下角有 Next 按钮
    ├─ css\                  第一页的样式、jQuery、jscex 动画库、love.js
    ├─ music\love.mp3        第一页背景音乐
    ├─ birthday\             第二页（ayusharma），整体作为子目录
    │   ├─ index.html
    │   ├─ vendor\           jQuery / Bootstrap / less.js / Signika 字体的本地副本
    │   ├─ stylesheet.css、effect.js、hbd.mp3、各种 png 等
    │   └─ ...
    ├─ node_modules\         仅用于本地起服务（http-server）
    ├─ package.json
    └─ README.md             本文件（替换了原仓库的 README）

## 页面衔接

- 第一页 index.html 末尾新增固定定位按钮：
  `<a id="next-page" href="./birthday/index.html">Next ➜ 下一份祝福</a>`
- 按钮延迟 6 秒淡入，避免打断开场；点击后进入 birthday/index.html。
- 第一页要先点一下画面中央的爱心（Come Baby 那颗），树才会开始生长，这是原作者设定的交互。

## 第一页等比缩放实现

index.html 末尾有一段自执行脚本，按当前窗口计算缩放系数并应用到 `#wrap`：

    s = Math.min(可视宽 / 1100, 可视高 / 680, 1)   // 只缩小不放大
    #wrap { transform-origin: top left; transform: scale(s) }
    #main { height: 680*s; margin-top: 居中偏移; overflow: hidden }

同时画布内的点击、鼠标移动事件把 `e.pageX - offset.left` 除以 `window.__hbScale`，
保证缩放后爱心命中区域与视觉位置一致。`resize` 与 `orientationchange` 事件会重新计算。

## 本地运行

双击 `D:\Download\file\birthday-start.bat`（已改为指向本目录），窗口会打印公网地址。
或手动：

    D:\Software\nodejs\node.exe D:\Download\Happy_birthday\node_modules\http-server\bin\http-server D:\Download\Happy_birthday -p 8081 -a 0.0.0.0 -c-1

浏览器打开 http://127.0.0.1:8081

## 说明

1. 第一页已做等比自适应：脚本按 `min(可视宽/1100, 可视高/680, 1)` 计算缩放系数，用 `transform: scale()` 把 1100x680 的整幅画面缩放并居中，不再出现横向滚动条，窗口缩放或手机竖屏都会自动重排。鼠标/触摸坐标同步除以缩放系数（`hbScaleFactor()`），所以在任何尺寸下点爱心都能正常触发树的生长。
2. 第二页原版依赖 Google 的 jQuery、Bootstrap、Google Fonts 等境外 CDN，国内会一直卡在加载动画；本项目已全部换成本地文件（birthday\vendor），断网也能打开。
3. 想要固定永久链接：把整个 Happy_birthday 目录（可排除 node_modules）上传 GitHub Pages / Vercel / Gitee Pages 即可。

## 第一页背景音乐（music\love.mp3）

原版只有 `<audio autoplay>`，没有任何控件。新版 Chrome/Edge/Safari 的自动播放策略要求「有用户交互」才允许出声，所以打开页面只会静默，看起来就像「歌加载不出来」。

现在的做法：

- 隐藏的 `<audio id="bgm" src="music/love.mp3" preload="auto" loop playsinline>`，不再依赖 `<source type="audio/mp3">`（那个 MIME 写法本身也不规范，正确的是 audio/mpeg）
- 左下角固定一个控音按钮：`♪ 点击播放音乐` / `♪ 音乐播放中`，点一次播放、再点一次暂停
- 页面任意位置首次点击/触摸会尝试自动起播，绕开自动播放限制；若被拦下，按钮会呼吸闪烁提示手动点击
- 加载失败时按钮文案变成 `♪ 加载失败，点此重试`，点击会 `audio.load()` 重新拉流
- 小屏下音乐按钮在左下、Next 按钮在右下，互不遮挡

注意 `arm()` 里的 `e.target.closest('#bgm-btn')` 判断不能去掉：文档捕获阶段的自动起播会抢在按钮处理器之前把音频播放起来，按钮处理器随后又把它暂停，表现就是「点了没反应」。

