# 請 Claude 幫你建立狀態板

[English](publish-prompt.en.md)

在 Claude 開一個新對話，把下面整段貼上：

```text
請把 GitHub 公開專案 https://github.com/Larryeng/claude-status-board 的 board/ 資料夾，
做成一個只有我看得到的新 artifact，標題是「Claude 狀態板」。

1. 先取得專案（git clone），讀過 board/ 裡的檔案，確認內容沒有問題再建立。
2. index.html 是首頁。board/ 裡其他的檔案都用原本的檔名一起放進去（capabilities.json 除外），不要改內容。
3. board/capabilities.json 就是這個 artifact 要宣告的 capabilities。
   如果我的帳號沒有「Claude Code Remote」這個連接器，就拿掉 mcp 那一段，其他照舊。
4. 完成後給我連結，並提醒我到 Claude 桌面版打開它，按頁面上的「安裝」。
5. 最後把 docs/report.md 裡的回報規則填上我的連結給我，提醒我貼到 Claude 的個人指示。
```

標題請保持不變，系統匣圖示要靠它找到狀態板的捷徑。介面預設跟著 Claude 的語言，也可以在設定裡切換中文和英文。

## 更新到新版

在同一個對話，或把你的 artifact 連結一起貼上：

```text
請用 https://github.com/Larryeng/claude-status-board 最新的 board/ 更新我的狀態板 <你的 artifact 連結>。
除了 capabilities.json，board/ 裡每個檔案都要放進去，包含新增的。檔名和 capabilities 照專案裡的，資料庫裡的內容不要動。
```

更新後，Claude 桌面版會再問一次權限。常駐程式和 `claudetop` 會自己換成新版。
