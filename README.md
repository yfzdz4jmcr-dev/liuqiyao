# 人生抉择 · 假如你是刘启耀

> **🚀 线上地址：<https://yfzdz4jmcr-dev.github.io/liuqiyao/>**
> 仓库：<https://github.com/yfzdz4jmcr-dev/liuqiyao>（GitHub Pages，main 分支根目录自动部署）
> `扫码打开-假如你是刘启耀.png` 为该网址的分享二维码，可直接投屏。

**更新流程**：改动本地文件后执行
`git add -A && git commit -m "说明" && git push`，
约 1 分钟后线上自动更新。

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
2. 视频已优化（2026-12-04）：720p / H.264 Main / CRF 26，共 3.5MB（原 13MB），
   且全部启用 faststart（边下边播）。弱网下若视频卡顿，页面自动降级为 SVG 插画。
   原始视频保留在 git 历史（提交 16da9af）中，可随时找回。
3. 微信内打开正常：视频已按 muted+playsinline 处理，音效需点击"音效 开"按钮。
