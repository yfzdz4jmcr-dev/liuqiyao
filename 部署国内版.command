#!/bin/bash
# 一键更新国内版（CloudBase 静态托管）—— 双击运行
# 前提：联网；首次运行会安装 CloudBase CLI 并要求扫码登录一次。
cd "$(dirname "$0")" || exit 1
ENV_ID="dead-peafowl-d2g537d5v172c5ab6"
URL="https://${ENV_ID}-1551002451.tcloudbaseapp.com/"

clear
echo "============================================"
echo "  更新国内版 · 假如你是刘启耀"
echo "============================================"

# 1. 确保 CLI 可用（首次会自动全局安装）
if ! command -v tcb >/dev/null 2>&1; then
  echo "  首次运行：正在安装 CloudBase CLI（约1分钟）..."
  npm i -g @cloudbase/cli || { echo "安装失败，请检查网络后重试"; exit 1; }
fi

# 2. 登录（已登录时会很快通过；未登录会弹浏览器扫码）
echo "  检查/完成登录授权（如弹出浏览器请扫码确认）..."
tcb login || exit 1

# 3. 只把站点文件放进暂存目录（避免把 .git 等本地文件传上去）
rm -rf /tmp/deploy-stage && mkdir -p /tmp/deploy-stage
cp -R index.html assets /tmp/deploy-stage/ || exit 1

# 4. 部署
echo "  正在上传（102 个文件，约1分钟）..."
tcb hosting deploy /tmp/deploy-stage / -e "$ENV_ID" || exit 1

echo ""
echo "============================================"
echo "  ✔ 更新完成：$URL"
echo "  （CDN 缓存约几分钟内刷新，急看可无痕窗口验证）"
echo "============================================"
