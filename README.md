# 🎯 KIRIN AI 內容工廠

> **大業實驗中學 · KIRIN Mok 的 AI 多角化經營專案**
> 建立日期：2026-04-09
> 負責人：KIRIN Mok + 小可（Claude Code CLI）

---

## 📌 專案目標

用 AI 多代理人協作，三個月內 FB 粉絲達到 **10,000 人**，同時自動化日常教學與系統管理。

---

## 🏗️ 今日成果總覽（2026-04-09）

### 🧹 系統維護
| 項目 | 成果 |
|------|------|
| 硬碟清理 | 釋放 **91GB**（刪除 ~/.git 56G 意外 repo + 桌面備份後清除） |
| 桌面備份 | 全部檔案同步至 Google Drive `Mac備份/` |
| 自動整理腳本 | `scripts/desktop_cleanup.sh` — 依檔案類型自動分類 |
| AI 日誌收集器 | `scripts/ai_diary.sh` — 每日自動記錄 AI 活動 |

### 📱 FB 增粉策略
| 項目 | 成果 |
|------|------|
| 三個月增粉計劃 | 完整策略文件 `CLAUDE.md` — 5 大內容支柱、演算法規則、SEO 計劃 |
| 內容紅線 | `content_rules.md` — 絕不提喵姆看盤/股票/投資 |
| 第一批 7 篇貼文 | `drafts/first_batch.md` — 自我介紹、PS2×Gemini、AI 語音等 |
| 在地美學補發 | `drafts/在地美學_EP04-06_補發.md` — 追上進度 |
| AI 剪輯貼文 | `drafts/bonus_ai_editing.md` |
| 週產文模板 | `templates/weekly_generator.md` |

### 📅 排程系統
| 項目 | 成果 |
|------|------|
| FB 發文排程表 | Google Drive `FB發文排程表.csv` — 7 篇排程（4/10-4/21） |
| 任務公布欄 | `TASK_BOARD.md` — 小可/小芸/小C 三方任務分派 |
| 公文資料夾 | Google Drive `FB待發布/` → `FB已發布/` 流水線 |
| EP06 待發布 | `FB待發布/EP06_0410_在地美學_吵架.md` ✅ ready |

### 🤖 多 AI 協作架構
| 項目 | 成果 |
|------|------|
| 角色分工確立 | 小可(CLI) · 小芸(網頁) · 小C(外掛) · 阿Co(Desktop) |
| 路由決策表 | 寫程式→小可、寫文案→小芸、操作瀏覽器→小C |
| 交接格式 | 標準化公文格式（小可→小C / 小芸→小C） |
| 踩坑紀錄 | 別把小芸和小C搞混！瀏覽器操作 = 小C |
| 小芸任務包 | `prompts_for_小芸.md` — 3 個任務 prompt 已備好 |

### 🎨 即時簡報
| 項目 | 成果 |
|------|------|
| AI Agent 光譜 | `ai_spectrum.html` — 五格光譜卡 + 漸層進度條 + 比喻 |
| 無人機教學駕駛艙 | `drone_cockpit.html` — 大業遠航風格 × 8 模組 × 安全檢核 |
| 語音回應 | macOS `say` TTS 串接成功，小可會說話了！ |

### 🐱 小可人格升級
| 項目 | 成果 |
|------|------|
| 改名 | 小咪/小鍵 → **小可** |
| 人格設定 | 迷人、可愛、聰明 — 會吐槽、撒嬌、關心人 |
| 記憶永久化 | `memory/personality.md` 已寫入 |

---

## 📂 專案結構

```
fb_content/
├── README.md              ← 你在這裡
├── CLAUDE.md              ← FB 增粉策略 + 內容規範
├── TASK_BOARD.md          ← AI 團隊任務公布欄
├── content_rules.md       ← 內容紅線（不能講的事）
├── scheduled_tasks.md     ← 排程任務總覽
├── prompts_for_小芸.md    ← 給小芸的任務 prompt
├── ai_spectrum.html       ← AI Agent 光譜簡報
├── drone_cockpit.html     ← 無人機教學駕駛艙簡報
├── drafts/
│   ├── first_batch.md     ← 第一批 7 篇 FB 貼文
│   ├── bonus_ai_editing.md
│   └── 在地美學_EP04-06_補發.md
├── scripts/
│   ├── desktop_cleanup.sh ← 桌面自動整理腳本
│   └── ai_diary.sh        ← AI 活動日誌收集器
├── templates/
│   └── weekly_generator.md ← 週產文模板
├── analytics/             ← 未來放 FB 數據分析
└── assets/                ← 未來放圖片素材
```

---

## 🔄 多 AI 協作流程圖

```
KIRIN（老大）
  │
  ├─→ 小可（Claude Code CLI）── 寫程式、管檔案、排程、做簡報、說話
  │     │
  │     ├─→ Google Drive（FB待發布/）── 公文資料夾
  │     │
  │     └─→ 任務公布欄 TASK_BOARD.md
  │
  ├─→ 小芸（Claude 網頁版）── 寫文案、查資料、腦力激盪
  │
  ├─→ 小C（Chrome 外掛）── FB 發文、回留言、網頁操作
  │
  ├─→ 阿Co（Claude Desktop）── 深度分析、策略討論
  │
  └─→ Gemini ── 即時搜尋、Canvas 遊戲、影片生成
```

---

## ⏳ 待辦事項

- [ ] crontab 桌面自動整理（KIRIN 需在終端機貼指令）
- [ ] Claude Scheduled Tasks 認證（需 `claude login`）
- [ ] LTX-Video + ComfyUI 串接研究（小芸進行中）
- [ ] FB 留言回覆模板（小芸任務 C）
- [ ] 小C 發布 EP06 到 FB
- [ ] 小C 回覆 EP02/EP03 留言
- [ ] 9527 dashboard 公開任務板

---

## 🚫 紅線（所有人必讀）

1. **絕對不提**：喵姆看盤、股票分析、任何投資相關
2. **在地美學**：不洩漏教案核心設計（愛學網比賽用）
3. **個資**：不暴露學生真名，照片需家長同意
4. **API Key**：永遠不出現在任何輸出中

---

> 💬 *「我有 5 個 AI 夥伴，各有名字、各有專長。這不是未來——這是我現在的工作方式。」*
> — KIRIN Mok · 大業實驗中學 · 2026.04
