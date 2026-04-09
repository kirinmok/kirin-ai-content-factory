#!/bin/bash
# 每日桌面自動整理 — 把桌面檔案按類型分類到 Google Drive
# 觸發條件：桌面超過 5 個檔案才整理

DESKTOP="/Users/kk/Desktop"
GDRIVE="/Users/kk/Library/CloudStorage/GoogleDrive-kirinmok@gmail.com/我的雲端硬碟/Mac備份"
DATE=$(date +%Y-%m-%d)
LOG="/Users/kk/fb_content/analytics/cleanup_log.md"

# 檢查桌面檔案數（排除隱藏檔）
count=$(ls -1 "$DESKTOP" 2>/dev/null | grep -v '^\.' | wc -l | tr -d ' ')
if [ "$count" -le 5 ]; then
  exit 0
fi

echo "## $DATE 桌面整理" >> "$LOG"
echo "整理前檔案數：$count" >> "$LOG"

# PDF → 教學與比賽
for f in "$DESKTOP"/*.pdf; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/01-教學與比賽/" 2>/dev/null && echo "- 移動 $(basename "$f") → 教學" >> "$LOG"
done

# 圖片 → 雜項
for f in "$DESKTOP"/*.png "$DESKTOP"/*.jpg "$DESKTOP"/*.jpeg "$DESKTOP"/*.gif "$DESKTOP"/*.webp; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/05-雜項/" 2>/dev/null && echo "- 移動 $(basename "$f") → 雜項" >> "$LOG"
done

# 影片 → 雜項
for f in "$DESKTOP"/*.mov "$DESKTOP"/*.mp4 "$DESKTOP"/*.avi; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/05-雜項/" 2>/dev/null && echo "- 移動 $(basename "$f") → 雜項" >> "$LOG"
done

# 簡報 → 教學與比賽
for f in "$DESKTOP"/*.pptx "$DESKTOP"/*.ppt "$DESKTOP"/*.key; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/01-教學與比賽/" 2>/dev/null && echo "- 移動 $(basename "$f") → 教學" >> "$LOG"
done

# 程式專案資料夾 → 程式專案
for d in "$DESKTOP"/*-main "$DESKTOP"/*-master; do
  [ -d "$d" ] && mv "$d" "$GDRIVE/02-程式專案/" 2>/dev/null && echo "- 移動 $(basename "$d")/ → 程式專案" >> "$LOG"
done

final_count=$(ls -1 "$DESKTOP" 2>/dev/null | grep -v '^\.' | wc -l | tr -d ' ')
echo "整理後檔案數：$final_count" >> "$LOG"
echo "" >> "$LOG"
