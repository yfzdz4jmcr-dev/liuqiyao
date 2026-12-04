# 人生抉择 · 假如你是刘启耀

> **🚀 国内版（推荐）：<https://dead-peafowl-d2g537d5v172c5ab6-1551002451.tcloudbaseapp.com/>**
> 腾讯云开发 CloudBase 静态托管，上海地域国内 CDN，视频秒开；体验版环境有效期至 2027-06-04（到期前 1 个月内可在控制台免费续期 6 个月）。
> GitHub Pages 国际版（对照/备用）：<https://yfzdz4jmcr-dev.github.io/liuqiyao/>
> 大陆访问速度不稳定时，以国内版为准；仓库同时是代码备份（原始视频保留在其 git 历史中）。
> 国内版二维码：`扫码打开-假如你是刘启耀-国内版.png`；局域网现场保底：双击 `启动手机预览.command`。
>
> **国内版更新方法**（改完本地文件后，双击 `部署国内版.command` 即可，或手动执行）：
> ```bash
> npm i -g @cloudbase/cli   # 仅首次需要；然后 tcb login 扫码登录一次
> rm -rf /tmp/deploy-stage && mkdir -p /tmp/deploy-stage
> cp -R index.html assets /tmp/deploy-stage/   # 只部署站点文件，不带 .git 等
> tcb hosting deploy /tmp/deploy-stage / -e dead-peafowl-d2g537d5v172c5ab6
> ```
> **代码备份**：改动可用 `git add -A && git commit -m "说明" && git push` 推到 GitHub 仓库留存（该仓库不再对外提供网页）。

面向手机端的互动式党史情景页：三幕抉择（饥寒 / 归队 / 生计），每个选择对应不同结局，
并与历史上的真实抉择（1935–1937 年，腰缠党的经费讨饭两年，分文未少）逐幕对照。

## 目录结构

```
.
├── index.html          # 互动页面（唯一入口，自包含全部逻辑与样式）
├── README.md           # 本说明
└── assets/
    ├── fonts/          # "Ma Shan Zheng" 毛笔字体（92 个 woff2 分片，按 unicode-range 按需加载）
    ├── images/         # 人物画像、油画、纸张纹理、噪点纹理
    └── videos/         # 封面 + 三幕视频（cover / scene1 / scene2 / scene6）
```

页面无任何外部依赖（无 CDN、无第三方脚本），视频均静音 + 内联播放（playsinline），
并自带 SVG 静态兜底：弱网或视频加载失败时自动降级为插画，不影响答题流程。

## 本地预览（手机同 Wi-Fi 访问）

在项目根目录执行：

```bash
python3 -m http.server 8099
```

手机连同一 Wi-Fi，浏览器打开 `http://<电脑IP>:8099`（电脑 IP 用 `ipconfig`／`ifconfig` 查看）。
关闭该命令即停止服务。

## 公开部署

任意静态托管均可，**整体上传根目录（index.html + assets/，保持相对结构不变）**：

- **GitHub Pages**：仓库 → Settings → Pages，选 main 分支根目录。
- **Netlify Drop**：拖入整个文件夹即可（<https://app.netlify.com/drop>）。
- **Vercel / 学校服务器 / 云虚拟主机**：把根目录内容放到网站根路径。

注意事项：

1. 必须通过 HTTP/HTTPS 访问，不要发单个 HTML 文件（手机浏览器打开本地 file://
   无法加载视频与字体）；发链接时直接发托管后的根地址即可，入口就是 index.html。
2. 影像呈现（2026-12-04 定稿）：四段视频已整体替换为精选剧照（WebP，共约 165KB），
   从根本上消除视频加载负担与移动端兼容问题；剧照未就绪时先呈现插画，随后渐显叠入。
   备选帧一览见 `剧照备选帧一览.jpg`，想换帧告知秒数即可重新截取。
   视频与全部历史版本保留在 git 历史中（原始视频：提交 16da9af），可随时找回。
4. 载入优化（2026-12-04）："Ma Shan Zheng" 毛笔字体已按页面实际用字子集化为单个
   49KB woff2（原为 92 个分片/3.6MB，弱网下会挤占小图片的加载；今后修改文案若新增
   毛笔字样文字，需重跑子集脚本）；HTML 由 158KB 瘦身至 53KB；纸纹转 WebP
   （161KB→101KB）；封面剧照与字体加了 preload。
3. 微信内打开正常：视频已按 muted+playsinline 处理，音效需点击"音效 开"按钮。
