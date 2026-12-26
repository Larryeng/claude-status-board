# 讓 Claude 把工作回報到狀態板

[English](report.en.md)

狀態板看不到一般對話的內容。Claude 要在工作時把進度寫進狀態板的資料庫，你才看得到標題和步驟。

## 做法

把下面這段加到 Claude 的個人設定（Settings 裡給 Claude 的指示），並換成你自己的 artifact 連結：

```text
做需要好幾步的工作時，把進度寫到我的狀態板 <你的 artifact 連結>：
用 artifact 的資料庫工具 db_write，在集合 work 裡，一件工作用一份文件 work/<簡短英文代號>。
開始時、換步驟時、需要我回覆時和結束時各寫一次。欄位：
title（做什麼，30 字內）、step（現在這一步，40 字內）、source（"claude"、"duet" 或 "code"）、
status（"running"、"waiting"、"done" 或 "failed"）、done 和 total（做到第幾步，可省略）、
startedAt 和 updatedAt（UTC 的 ISO 8601 時間）。
不要寫入密碼、金鑰或別人的個人資料。這個工具可能要先搜尋載入。真的沒有的話就略過，不用提醒我。
```

## 注意

- 對話要有 artifact 工具才寫得進去，沒有的對話不會出現在狀態板上。
- 刪掉對話時，狀態板不會收到通知，所以沒消息的工作會自己消失：30 分鐘沒有回報就移到下方，進行中的 2 小時後、在等你的 12 小時後不再顯示。
- 不想等的話，按工作旁邊的「清掉」。「最近完成」可以逐筆清掉或全部清掉，按錯了有幾秒可以放回。如果那個對話其實還在跑，下次回報時會再出現。
- 想看到 Claude Duet 臨時接的工作，把同一段指示也貼給 Duet。能不能寫入，要看它當時有沒有這個工具。

## 其他可以寫的資料

| 文件 | 內容 |
|---|---|
| `account/plan` | `{ "renews": "YYYY-MM-DD", "cycle": "month" 或 "year", "plan": "Pro" }`，續約日，也可以在面板上直接填 |
| `account/duet` | `{ "used", "total", "reset", "ends", "at" }`，Duet 額度（美元），時間用毫秒 |

完整格式寫在 [`board/index.html`](../board/index.html) 開頭的註解。
