#!/bin/bash
# AI 生活實驗日記 — 每日自動收集素材
# 掃描今天的 AI 活動，寫入日記

DATE=$(date +%Y-%m-%d)
DAY_NAME=$(date +%A)
DIARY_DIR="/Users/kk/fb_content/diary"
DIARY_FILE="$DIARY_DIR/$DATE.md"

mkdir -p "$DIARY_DIR"

# 如果今天已經有日記就跳過
[ -f "$DIARY_FILE" ] && exit 0

cat > "$DIARY_FILE" << EOF
# AI 生活實驗日記 — $DATE ($DAY_NAME)

## 今日 AI 活動自動掃描

### Git 活動（今天 commit 了什麼）
\`\`\`
$(cd /Users/kk/stock_analyzer && git log --oneline --since="$DATE" --until="$(date -v+1d +%Y-%m-%d)" 2>/dev/null || echo "無")
$(cd /Users/kk/fb_content && git log --oneline --since="$DATE" --until="$(date -v+1d +%Y-%m-%d)" 2>/dev/null || echo "無")
\`\`\`

### Claude 對話次數
\`\`\`
$(ls -la /Users/kk/.claude/projects/ 2>/dev/null | wc -l | tr -d ' ') 個專案在追蹤中
\`\`\`

### 桌面整理紀錄
\`\`\`
$(tail -10 /Users/kk/fb_content/analytics/cleanup_log.md 2>/dev/null || echo "今天沒有整理")
\`\`\`

### crontab 執行紀錄
\`\`\`
$(tail -5 /Users/kk/stock_analyzer/logs/cron.log 2>/dev/null || echo "無")
\`\`\`

---

## ✍️ 手動補充區（KIRIN 填寫）

### 今天最酷的 AI 發現：
> （填入：例如 PS2 手把接 Gemini Canvas 玩遊戲）

### 今天解鎖了什麼：
> （填入：例如成功讓 Claude 自動整理桌面）

### 可以變成 FB 貼文的素材：
> （填入：一句話描述，例如「用 20 年前的手把玩 AI 遊戲」）

### 學生/同事的反應：
> （填入：如果有的話）

---

## 🤖 週末 AI 會自動把這週日記轉成 FB 貼文草稿
EOF

echo "✅ 今日日記已建立：$DIARY_FILE"
