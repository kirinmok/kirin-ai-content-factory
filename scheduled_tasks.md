# Claude 排程任務設定清單

> 等 RemoteTrigger 認證通過後，用這份文件一次建完所有排程。
> 建立日期：2026-04-09

---

## 任務 1：每週 FB 內容生成

- **名稱**：weekly-fb-content-generator
- **頻率**：每週日早上 06:00（台北）= UTC 週六 22:00
- **Cron**：`0 22 * * 6`
- **Repo**：https://github.com/kirinmok/miao-mu-report（或另建 fb-content repo）
- **Model**：claude-sonnet-4-6

### Prompt：
```
你是 KIRIN 老師的 FB 社群經營助手。KIRIN 是台灣國中 STEAM/藝術老師，教無人機、3D 列印、AI 藝術、微電影創作。

## 任務
生成本週 6 篇 FB 貼文草稿，存到 drafts/ 資料夾。

## 步驟
1. 讀取 templates/weekly_generator.md 了解格式要求
2. 讀取 CLAUDE.md 了解品牌定位和內容支柱
3. 讀取 drafts/ 最近的草稿，避免重複主題
4. 根據以下排程生成 6 篇草稿：
   - 週二 07:30 — P1 教學現場（圖文）
   - 週二 20:00 — P2 AI 工具（Reels 腳本）
   - 週三 12:00 — P3 教師心法（長文 800-1200 字）
   - 週四 07:30 — P4 STEAM 教程（輪播圖步驟）
   - 週五 12:00 — Reels 腳本（60 秒分鏡）
   - 週日 10:00 — P5 互動投票文
5. 每篇包含：勾子句開頭、正文、CTA、5 個 hashtag、配圖建議、社團跨發改寫角度
6. 存到 drafts/week_YYYY-MM-DD.md（以週日日期命名）
7. Git commit 並 push

## 寫作風格
- 繁體中文台灣用語
- 口語化但有專業深度
- 段落短（手機閱讀友善）
- 真實 > 完美
```

---

## 任務 2：每日桌面自動整理

- **名稱**：daily-desktop-cleanup
- **頻率**：每天晚上 23:00（台北）= UTC 15:00
- **Cron**：`0 15 * * *`
- **說明**：這個任務需要跑在本地（crontab），因為遠端無法存取本機檔案系統

### 本地腳本（需寫入 crontab）：
```bash
#!/bin/bash
# ~/fb_content/scripts/desktop_cleanup.sh
# 每日桌面整理：把桌面檔案按類型分類到 Google Drive

DESKTOP="/Users/kk/Desktop"
GDRIVE="/Users/kk/Library/CloudStorage/GoogleDrive-kirinmok@gmail.com/我的雲端硬碟/Mac備份"
DATE=$(date +%Y-%m-%d)
LOG="/Users/kk/fb_content/analytics/cleanup_log.md"

# 如果桌面有超過 5 個檔案（排除隱藏檔），執行整理
count=$(ls -1 "$DESKTOP" 2>/dev/null | grep -v '^\.' | wc -l | tr -d ' ')
if [ "$count" -le 5 ]; then
  exit 0
fi

echo "## $DATE 桌面整理" >> "$LOG"
echo "整理前檔案數：$count" >> "$LOG"

# PDF → 01-教學與比賽
for f in "$DESKTOP"/*.pdf; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/01-教學與比賽/" 2>/dev/null && echo "- 移動 $(basename "$f") → 教學" >> "$LOG"
done

# 圖片 → 05-雜項/截圖
for f in "$DESKTOP"/*.{png,jpg,jpeg,gif,webp}; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/05-雜項/" 2>/dev/null && echo "- 移動 $(basename "$f") → 雜項" >> "$LOG"
done

# 影片 → 05-雜項
for f in "$DESKTOP"/*.{mov,mp4,avi}; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/05-雜項/" 2>/dev/null && echo "- 移動 $(basename "$f") → 雜項" >> "$LOG"
done

# 簡報 → 01-教學與比賽
for f in "$DESKTOP"/*.{pptx,ppt,key}; do
  [ -f "$f" ] && mv "$f" "$GDRIVE/01-教學與比賽/" 2>/dev/null && echo "- 移動 $(basename "$f") → 教學" >> "$LOG"
done

# 程式專案資料夾 → 02-程式專案
for d in "$DESKTOP"/*-main "$DESKTOP"/*-master; do
  [ -d "$d" ] && mv "$d" "$GDRIVE/02-程式專案/" 2>/dev/null && echo "- 移動 $(basename "$d")/ → 程式專案" >> "$LOG"
done

final_count=$(ls -1 "$DESKTOP" 2>/dev/null | grep -v '^\.' | wc -l | tr -d ' ')
echo "整理後檔案數：$final_count" >> "$LOG"
echo "" >> "$LOG"
```

### Crontab 設定：
```
# 每天 23:00 自動整理桌面
0 23 * * * /bin/bash /Users/kk/fb_content/scripts/desktop_cleanup.sh
```

---

## 任務 3：每週知識重整（Obsidian）

- **名稱**：weekly-knowledge-review
- **頻率**：每週日早上 08:00（台北）= UTC 00:00
- **Cron**：`0 0 * * 0`
- **說明**：同樣需要本地存取（Obsidian vault 在本機）

### 本地方案：用 Claude CLI 本地執行
```bash
# crontab 設定
0 8 * * 0 cd /Users/kk/Obsidian && /opt/homebrew/bin/claude -p "執行每週知識重整，參考 ~/Documents/Claude/Scheduled/weekly-knowledge-review/ 的任務說明" --auto
```

---

## 遠端 vs 本地判斷

| 任務 | 需要本機檔案？ | 方案 |
|------|--------------|------|
| FB 內容生成 | ❌ 不需要（用 repo） | ✅ RemoteTrigger（遠端） |
| 桌面自動整理 | ✅ 需要 | ⚡ crontab（本地腳本） |
| 知識重整 | ✅ 需要 Obsidian | ⚡ crontab + Claude CLI |

---

## 待辦
- [ ] 解決 RemoteTrigger 認證問題
- [ ] 建立 fb-content GitHub repo（讓遠端任務有地方存草稿）
- [ ] 寫入 crontab（桌面整理 + 知識重整）
- [ ] 連接 MCP connectors（如需要 Google Drive、Facebook API）
