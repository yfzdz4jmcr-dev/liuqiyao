#!/bin/bash
# 人生抉择 · 假如你是刘启耀 —— 手机局域网预览（macOS）
# 双击本文件即可运行；关闭终端窗口即停止服务。
cd "$(dirname "$0")" || exit 1

PORT=8099
IP=$(ipconfig getifaddr en0 2>/dev/null)
[ -z "$IP" ] && IP=$(ipconfig getifaddr en1 2>/dev/null)

clear
echo "============================================"
echo "  人生抉择 · 假如你是刘启耀 —— 手机预览"
echo "============================================"
if [ -n "$IP" ]; then
  QRDATA="http%3A%2F%2F${IP}%3A${PORT}%2F"
  echo "  1. 手机连接与本机相同的 Wi-Fi，或让手机连本机热点"
  echo "  2. 手机浏览器打开（或扫下方二维码）："
  echo ""
  echo "      http://${IP}:${PORT}/"
  echo ""
  if curl -sm 8 -o "扫码访问-局域网.png" \
    "https://api.qrserver.com/v1/create-qr-code/?size=600x600&data=${QRDATA}"; then
    echo "  3. 二维码已重新生成（IP 变了会自动更新）：扫码访问-局域网.png"
    open "扫码访问-局域网.png" 2>/dev/null
  else
    echo "  （当前离线，请手动在手机上输入上面的网址）"
  fi
  echo ""
  echo "  若 macOS 首次弹出防火墙询问，请点「允许」。"
else
  echo "  未检测到本机局域网 IP。"
  echo "  请先连接 Wi-Fi 或开启热点，再重新双击运行本文件。"
fi
echo "============================================"
echo ""
python3 -m http.server "$PORT" --bind 0.0.0.0
