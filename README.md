# Claude 狀態板

[English](README.en.md)

放在 Windows 桌面角落的小視窗，讓你隨時看到 Claude 正在做什麼、額度用了多少、接下來會跑哪些排程。另外有終端機版 `claudetop`，用起來像 `htop`。

![狀態板的完整面板，左邊是工作進行中，右邊是在等你回覆](images/board.png)

> 這是個人作品，不是 Anthropic 的產品，也沒有經過 Anthropic 認可。Claude 是 Anthropic 的商標。

## 能做什麼

- **現在在做什麼：** 工作標題、目前步驟、做到第幾步。在等你回覆時會變色提醒。
- **額度：** 五小時和每週用量，以及什麼時候重置，自動更新。
- **排程：** 未來 24 小時會跑哪些，上次成功還是失敗。
- **待在系統匣：** 關掉視窗後，時鐘旁邊的圖示還在，點一下就看得到用量。
- **小條：** 縮成一小條放在右下角或螢幕最上面，貓頭鷹會跟著狀態換動作。
- **終端機版：** 打 `claudetop` 就能全螢幕監看。

![小條的五種狀態：閒置、寫東西、查資料、等你回覆、完成](images/bar.png)

## 先選要裝哪一種

| | 終端機版 `claudetop` | 桌面狀態板 |
|---|---|---|
| 適合 | 平常就開著終端機的人 | 想要視窗和系統匣圖示的人 |
| 語言 | 繁體中文和英文 | 繁體中文和英文 |
| 安裝 | 一行指令 | 請 Claude 幫你建立，再按安裝 |
| 用量 | 有 | 有 |
| 這台電腦上的 Claude Code | 有 | 有 |
| 對話、Duet 和排程 | 需要桌面狀態板同時開著 | 有 |

兩種都需要 Windows 10 或 11，以及登入好的 [Claude Code](https://code.claude.com/docs)，用量是向它問的。不需要 Python 或 Node.js。

## 安裝終端機版

在 PowerShell 貼上：

```powershell
irm https://raw.githubusercontent.com/Larryeng/claude-status-board/main/install.ps1 | iex
```

重新打開終端機，輸入：

```
claudetop
```

想先看過腳本再執行，可以下載整個專案，打開 [`install.ps1`](install.ps1) 檢查後執行 `.\install.ps1`。它會用 Windows 內建的編譯器，在你的電腦上把原始碼做成執行檔，不會下載現成的程式。

![claudetop 的畫面](images/claudetop.png)

| 按鍵 | 作用 |
|---|---|
| `1` `2` `3` 或 Tab | 切換工作、排程、程式 |
| `↑` `↓` | 捲動 |
| `r` | 立即更新 |
| `l` | 切換中文和英文，會記住 |
| `s` | 顯示或隱藏貓頭鷹 |
| `w` | 貓頭鷹看起來太瘦或太胖時，換另一種寬度 |
| `q` | 離開 |

只想看一眼的話，用 `claudetop --once`，印出目前狀態就結束。

Windows 是中文時顯示中文，其他語言顯示英文。只想換這一次的話，用 `claudetop --lang en` 或 `--lang zh`。

## 安裝桌面狀態板

狀態板是一個 Claude artifact，每個人要在自己的帳號裡建立一份，資料才會是自己的。

1. 在 Claude 開一個新對話，貼上[這段請求](docs/publish-prompt.md)，Claude 會幫你建立。
2. 在電腦的 **Claude 桌面版**打開建立好的 artifact，按頁面上的「安裝」。
3. 狀態板打開後，按「允許並開始」。
4. 按「開啟用量監看」，再按「安裝常駐程式」。後者讓圖示在關掉視窗後還留著。
5. **加入[回報規則](#加入回報規則必做)。** 沒做這一步，對話裡的工作不會出現在狀態板上。

圖示第一次可能藏在工作列的 `^` 裡，拖出來就會一直顯示。

### 加入回報規則（必做）

排程和這台電腦上的 Claude Code 會自動出現。**一般對話裡的工作，要 Claude 自己寫進狀態板才看得到**，所以要先告訴它這條規則。

1. 複製下面這段，把 `<你的 artifact 連結>` 換成你自己的狀態板連結。
2. 打開 Claude 的設定，貼到給 Claude 的個人指示裡，儲存。
3. 開一個**新對話**，請它做一件需要好幾步的事，狀態板就會出現標題和步驟。

```text
做需要好幾步的工作時，把進度寫到我的狀態板 <你的 artifact 連結>：
用 artifact 的資料庫工具 db_write，在集合 work 裡，一件工作用一份文件 work/<簡短英文代號>。
開始時、換步驟時、需要我回覆時和結束時各寫一次。欄位：
title（做什麼，30 字內）、step（現在這一步，40 字內）、source（"claude"、"duet" 或 "code"）、
status（"running"、"waiting"、"done" 或 "failed"）、done 和 total（做到第幾步，可省略）、
startedAt 和 updatedAt（UTC 的 ISO 8601 時間）。
不要寫入密碼、金鑰或別人的個人資料。這個工具可能要先搜尋載入。真的沒有的話就略過，不用提醒我。
```

- 規則只對之後新開的對話有效。已經在跑的對話，把同一段直接貼進去就好。
- 簡單的問答不會回報，這是正常的。
- 狀態板只顯示收到的回報，不會用用量去猜。沒收到時會顯示「沒有收到工作回報」。
- 刪掉對話後，它最後的狀態會先留著。按「清掉」可以馬上移除，不按的話過一陣子也會自己消失。

欄位說明和 Duet 的做法在[這份說明](docs/report.md)。

### 設定

面板右上角的滑桿圖示裡有：語言（中文或英文）、永遠在最上層、小條放在螢幕最上面、關閉視窗後留在系統匣、動態光效、快捷鍵 Alt + Shift + S、通知，以及安裝 `claudetop`。

## 它會讀寫什麼

狀態板會要求「完整存取」權限，因為它要讀檔案和執行程式。實際用到的只有這些：

| | 內容 |
|---|---|
| 讀 | `~/.claude/projects` 裡的 Claude Code 工作紀錄，只在你的電腦上處理 |
| 讀 | 你的排程清單，透過 Claude 的「Claude Code Remote」連接器 |
| 執行 | `claude` 的用量查詢，不送訊息給模型，也不花額度 |
| 寫 | `~/.claude-board`（常駐程式和目前狀態）、`~/.local/bin/claudetop.exe` |
| 寫 | 你自己那份 artifact 的資料庫：用量數字、續約日、安裝紀錄 |

- 沒有任何資料會送到這個專案的作者。
- 常用字的字型放在專案裡，少見的字才從 jsDelivr 下載。
- 你的狀態板裡有工作名稱和排程名稱，**不要把自己的 artifact 公開分享**。想推薦給別人，請分享這個專案。

## 移除

- **終端機版：** 用狀態板裝的，在設定按「移除」。用指令裝的，下載專案後執行 `.\install.ps1 -Uninstall`。
- **桌面狀態板：** 先到設定關掉「關閉視窗後留在系統匣」，常駐程式會一起移除。再到 Windows 的「已安裝的應用程式」解除安裝，最後在 Claude 刪掉那個 artifact。

## 常見問題

**關掉視窗，圖示就不見了。**
要先裝常駐程式：設定裡打開「關閉視窗後留在系統匣」。

**Claude 明明在工作，狀態板卻顯示「沒有收到工作回報」。**
那個對話沒有回報。先確認已經[加入回報規則](#加入回報規則必做)，而且對話是在加入之後才開的。

**顯示「Claude Code 還沒登入」或讀不到用量。**
打開終端機執行 `claude` 登入一次，再按更新。

**每次更新後都再問一次權限。**
這是 Claude 對 artifact 的規則，頁面換了新版就要重新同意。

**可以在 macOS 或 Linux 用嗎？**
系統匣的常駐程式只支援 Windows。`claudetop` 可以用 Mono 編譯，但只在 Linux 上用範例資料試過，macOS 沒試過。

**介面有其他語言嗎？**
有繁體中文和英文。`claudetop` 看 Windows 的語言，桌面狀態板看 Claude 的語言，也可以在設定的第一列切換，系統匣圖示會跟著換。

## 已知限制

- 用量來自 Claude Code 的內部查詢，不是公開的 API。Claude Code 改版後可能會讀不到。
- Claude Duet 的額度目前沒有自動來源。寫進狀態板一次之後（[格式在這裡](docs/report.md)），可以在面板直接輸入新的數字。
- 你臨時交代給 Duet 的工作，要 Duet 自己回報才看得到。

## 開發

```
board/
  index.html          狀態板本體，一個檔案，沒有建置步驟
  orbs.js             點陣球動畫
  tray.cs.txt         系統匣常駐程式（C# 5，WinForms）
  top.cs.txt          claudetop（C# 5）
  ui.woff2            面板用的圓體字（常用字）
  round.ttf           彈出框用的圓體字
  capabilities.json   artifact 要宣告的功能
install.ps1           claudetop 的安裝腳本
```

介面的每一句都同時寫中文和英文：`index.html` 用 `say("中文", "English")`，C# 用 `Say("中文", "English")`，頁面上固定的字把英文放在 `data-en`。

兩支 C# 程式要維持 C# 5 的語法，因為 Windows 內建的編譯器只支援到這裡。改過程式後記得把版本號加一，已經安裝的人才會更新：

- `tray.cs.txt` 的 `Version` 要和 `index.html` 的 `KEEP` 相同
- `top.cs.txt` 的 `Version` 要和 `index.html` 的 `CLI` 相同

## 授權

程式碼和貓頭鷹圖案採用 [MIT 授權](LICENSE)。點陣球動畫和字型來自其他專案，見 [THIRD_PARTY.md](THIRD_PARTY.md)。
