# Claude Status Board

[繁體中文](README.md)

A small window for the corner of your Windows desktop that shows what Claude is doing, how much of your limits is used, and which scheduled tasks run next. A terminal version, `claudetop`, works in the manner of `htop`.

![The full panel: working on the left, waiting for you on the right](images/board.png)

> A personal project. It is not made or endorsed by Anthropic. Claude is a trademark of Anthropic. The interface is in Traditional Chinese only for now.

## Install the terminal version

You need Windows 10 or 11 and [Claude Code](https://code.claude.com/docs), signed in. No Python or Node.js.

```powershell
irm https://raw.githubusercontent.com/Larryeng/claude-status-board/main/install.ps1 | iex
```

Open a new terminal and type `claudetop`. Press `q` to leave, `1` `2` `3` to switch views, `w` if the owl looks too thin or too wide. `claudetop --once` prints the state and exits.

The script compiles the source on your computer with the C# compiler that ships with Windows; it downloads no ready-made program. To read it first, clone the repository and run `.\install.ps1`.

![claudetop](images/claudetop.png)

## Install the desktop board

The board is a Claude artifact, and each person creates their own copy.

1. Start a chat with Claude and paste [this request](docs/publish-prompt.md).
2. Open the new artifact in the **Claude desktop app** and press 安裝 (Install) on the page.
3. In the board, press 允許並開始 (Allow and start), then 開啟用量監看 (Watch usage) and 安裝常駐程式 (Install the companion). The companion keeps the tray icon after you close the window.

Scheduled tasks and Claude Code sessions on this computer appear by themselves. Work in ordinary chats appears only when Claude reports it: see [docs/report.md](docs/report.md).

![The small bar in five states](images/bar.png)

## What it reads and writes

- Reads `~/.claude/projects` (Claude Code session logs, processed on your computer) and your list of scheduled tasks, through Claude's "Claude Code Remote" connector.
- Runs a usage query in `claude`. It sends nothing to a model and costs nothing.
- Writes `~/.claude-board`, `~/.local/bin/claudetop.exe`, and the database of your own artifact.
- Sends nothing to the author. The panel's font comes from jsDelivr.

Your board holds the names of your tasks, so **do not share your own artifact publicly**. Share this repository instead.

## Limits

- The usage query is internal to Claude Code, not a public API, and may stop working when Claude Code changes.
- The tray companion is Windows only. `claudetop` also compiles with Mono, tried on Linux with sample data only.

## License

[MIT](LICENSE). The dotted-orb animation and the typeface come from other projects: see [THIRD_PARTY.md](THIRD_PARTY.md).
