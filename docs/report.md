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
- 想看到 Claude Duet 臨時接的工作，把下面的 Duet 規則貼給它。能不能寫入，要看它當時有沒有這個工具。

## 給 Claude Duet 的規則

Duet 常常隔很久才收到你的回覆，工作容易一直停在「在等你」。這份規則多寫了三件事：什麼才算在等你、你回覆後要先改狀態、怎麼清掉。換成你自己的連結，貼給 Duet，請它記成固定規則：

```text
請把這段記成固定規則。
我的狀態板：<你的 artifact 連結>
你幫我做需要好幾步的工作時，用 artifact 的資料庫工具（db_list、db_get、db_write，可能要先搜尋載入）把進度寫到集合 work。一件工作用一份文件 work/<簡短英文代號>，從頭到尾用同一份。

【欄位】
title：做什麼，30 字內
step：現在這一步，40 字內
source：固定寫 "duet"
status："running"、"waiting"、"done" 或 "failed"
done、total：做到第幾步，可省略
startedAt、updatedAt：UTC 的 ISO 8601 時間。先查現在時間再寫，不要用猜的。

【寫入】
新工作用 set。已經有的文件，先讀出 version，再用 merge 並帶上 ifVersion，不帶會被拒絕。被拒絕就重讀 version 再寫一次。

【什麼時候才寫 waiting】
只有「我不回答或不動手，你就做不下去」才寫 waiting，step 寫清楚要我做什麼。下面兩種都寫 done：
- 你的部分已經交給我，剩下的是我自己要用、要貼、要交的。
- 在等日期、等網站開放、等別人回信。step 寫什麼時候再處理，時間到了再改回 running。

【我回覆以後，先改狀態，再做別的】
我說「做完了」「好了」，或給了你要的東西：
- 還有下一步，改成 running，step 寫新的步驟。
- 沒有下一步，改成 done。
我說的可能是別的對話寫的工作。用 db_list 找標題符合的那一件來改，分不出是哪一件就問我。

【清掉】
我說「清掉」「不做了」「不用管了」，就讀出 version，用 delete 刪掉那份文件。只刪我指的那一件。集合 account 不要動。

【每次回覆我之前檢查】
你寫的工作裡，已經結束的不能還停在 running 或 waiting。完成的改 done，做不成的改 failed，並在 step 寫原因。

不要寫入密碼、金鑰或別人的個人資料。真的沒有這些工具就略過，不用提醒我。
```

## 其他可以寫的資料

| 文件 | 內容 |
|---|---|
| `account/plan` | `{ "renews": "YYYY-MM-DD", "cycle": "month" 或 "year", "plan": "Pro" }`，續約日，也可以在面板上直接填 |
| `account/duet` | `{ "used", "total", "reset", "ends", "at" }`，Duet 額度（美元），時間用毫秒 |

完整格式寫在 [`board/index.html`](../board/index.html) 開頭的註解。
