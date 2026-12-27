# Claude Status Board

[繁體中文](README.md)

A small window for the corner of your Windows desktop that shows what Claude is doing, how much of your limits is used, and which scheduled tasks run next. A terminal version, `claudetop`, works in the manner of `htop`.

![The full panel: working on the left, waiting for you on the right](images/board.en.png)

> A personal project. It is not made or endorsed by Anthropic. Claude is a trademark of Anthropic.

## What it does

- **What is happening now:** the task, its current step and how far along it is. The colour changes when Claude is waiting for you.
- **Limits:** five-hour and weekly usage, and when each resets. Updated by itself.
- **Schedule:** what runs in the next 24 hours, and whether the last run worked.
- **Stays in the tray:** close the window and an icon next to the clock still shows your usage.
- **Small bar:** shrinks to a strip at the lower right or the top of the screen, with an owl that acts out what is going on.
- **Big view:** fills a second monitor with the current task, usage, schedule and a large owl.
- **Several windows at once:** keep the big view on one screen, and the small bar, work, usage, schedule or just the owl wherever you like.
- **Terminal:** type `claudetop` to watch full screen.

![The small bar in five states: idle, writing, researching, waiting for you, done](images/bar.en.png)

![Several small windows on the main screen and the big view on the second one](images/windows.en.png)

## Which one to install

| | Terminal: `claudetop` | Desktop board |
|---|---|---|
| Good for | People who live in a terminal | People who want a window and a tray icon |
| Language | English and Traditional Chinese | English and Traditional Chinese |
| How | One command | Ask Claude to create it, then press Install |
| Usage limits | Yes | Yes |
| Claude Code on this computer | Yes | Yes |
| Chats, Duet and schedule | Only while the desktop board is open | Yes |

Both need Windows 10 or 11 and [Claude Code](https://code.claude.com/docs), signed in, because that is what they ask for the usage figures. No Python or Node.js.

## Install claudetop

Paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/Larryeng/claude-status-board/main/install.ps1 | iex
```

What that command does:

1. Downloads the source code of `claudetop` from this repository.
2. Compiles it on your computer with the C# compiler that ships with Windows. No ready-made program is downloaded.
3. Puts `claudetop.exe` in `%USERPROFILE%\.local\bin`, and adds that folder to your own PATH if it is missing.

It needs no administrator rights. To read the script before running it, clone the repository, open [`install.ps1`](install.ps1), then run `.\install.ps1`.

Now open a new terminal and type:

```
claudetop
```

![claudetop in English](images/claudetop.en.png)

### Commands

| Command | What it does |
|---|---|
| `claudetop` | Watch full screen |
| `claudetop --once` | Print the current state and exit |
| `claudetop --lang en` | Use English this time (`zh` for Chinese) |
| `claudetop --add-path` | Add the program's folder to your PATH |
| `claudetop --version` | Show the version |
| `claudetop --help` | Show this list |

### Keys

| Key | What it does |
|---|---|
| `1` `2` `3` or Tab | Switch between tasks, schedule and programs |
| `↑` `↓` | Scroll |
| `r` | Refresh now |
| `l` | Switch between English and Chinese, and remember it |
| `s` | Show or hide the owl |
| `w` | Use the other drawing if the owl looks too thin or too wide |
| `q` | Quit |

It starts in Chinese when Windows is in Chinese, and in English otherwise.

## Install the desktop board

The board is a Claude artifact. Each person creates their own copy, so your data stays yours.

1. Start a chat with Claude and paste [this request](docs/publish-prompt.en.md). Claude creates the board for you.
2. Open the new artifact in the **Claude desktop app** and press **Install** on the page.
3. In the board, press **Allow and start**.
4. Press **Watch usage**, then **Install the companion**. The companion keeps the tray icon after you close the window.
5. **[Add the reporting rule](#add-the-reporting-rule-required).** Without it, work in your chats does not appear on the board.

The icon may start out hidden behind `^` on the taskbar. Drag it out and it stays.

The board is in Chinese when Claude is in Chinese, and in English otherwise. To choose yourself, open the settings (the sliders icon) and use the first row, **Language**. The tray icon follows.

### Add the reporting rule (required)

Scheduled tasks and Claude Code sessions on this computer appear by themselves. **Work in ordinary chats appears only when Claude writes it to the board**, so Claude needs this rule first.

1. Copy the text below and replace `<link to your artifact>` with the link to your own board.
2. Open the settings in Claude, paste it into your instructions for Claude, and save.
3. Start a **new chat** and ask for something that takes several steps. Its title and step appear on the board.

```text
When a job takes several steps, report progress to my status board <link to your artifact>:
use the artifact database tool db_write, in the collection work, one document per job: work/<short-english-id>.
Write at the start, when the step changes, when you need my answer, and at the end. Fields:
title (what the job is, under 30 characters), step (what is happening now, under 40 characters), both in English,
source ("claude", "duet" or "code"), status ("running", "waiting", "done" or "failed"),
done and total (step counts, optional), startedAt and updatedAt (ISO 8601 time in UTC).
Never write passwords, keys or other people's personal details. You may need to search for this tool before you can call it. If it is really missing, skip this without telling me.
```

- The rule applies to chats you start afterwards. For a chat that is already running, paste the same text into it.
- Simple questions are not reported. That is normal.
- The board shows only what is reported and never guesses from your usage. With nothing to show, it says "No work reported".
- After you delete a chat, its last status stays for a while. Press **Clear** to remove it right away, or let it disappear by itself.

[This page](docs/report.en.md) explains the fields and how to include Claude Duet.

## Use several windows

Press the screen icon at the top of the panel for the **big view**. With two monitors it fills the second one. Move the pointer to see its buttons:

| Button | What it does |
|---|---|
| Four corners | Switch between filling the screen and a window you can resize |
| Two arrows | Move to the other monitor |
| Small bar | Open the small bar as well |
| Small panel | Go back to the panel |

For the rest, open the settings and look for **More windows at once**: Small bar, Work, Usage, Next and Owl. Open as many as you like.

- Drag a window to any monitor. It stays there, also after a restart. If you unplug that monitor, the window waits on another one and goes back later.
- Right-click for size, always on top, or close. Double-click opens the board.
- These windows belong to the companion, so they need it installed, and they stay when you close the board.
- With nothing to do for a minute the owl rests, and the windows use almost no processor time.

## What it reads and writes

The board asks for full access because it reads files and runs programs. This is all it uses:

| | What |
|---|---|
| Reads | Claude Code session logs in `~/.claude/projects`, processed on your computer only |
| Reads | Your list of scheduled tasks, through Claude's "Claude Code Remote" connector |
| Runs | A usage query in `claude`. It sends nothing to a model and costs nothing |
| Writes | `~/.claude-board` (the companion and the current state) and `~/.local/bin/claudetop.exe` |
| Writes | The database of your own artifact: usage figures, renewal date, install log |

- Nothing is sent to the author of this project.
- The panel brings the typeface for common characters with it. Only rarer ones are downloaded from jsDelivr.
- Your board holds the names of your tasks, so **do not share your own artifact publicly**. Share this repository instead.

## Remove

- **claudetop:** if you installed it from the board, press **Remove** in its settings. If you used the command, clone the repository and run `.\install.ps1 -Uninstall`.
- **Desktop board:** first turn off **Stay in the tray after closing** in its settings, which also removes the companion. Then uninstall it under Installed apps in Windows, and delete the artifact in Claude.

## Limits

- The usage query is internal to Claude Code, not a public API, and may stop working when Claude Code changes.
- The board cannot read Claude Duet's own credit. You can [have Duet report it](docs/report.en.md#have-duet-report-its-own-credit), provided Duet can see it. Once a figure has been written to the board, you can also type in a new one in the panel.
- The tray companion is Windows only. `claudetop` also compiles with Mono, tried on Linux with sample data only.

## Development

```
board/
  index.html          the board: one file, no build step
  orbs.js             the dotted-orb animation
  tray.cs.txt         the tray companion (C# 5, WinForms)
  top.cs.txt          claudetop (C# 5)
  pet-*.png           the owl's movements for the small windows
  ui.woff2            the panel's typeface (common characters)
  round.ttf           the typeface of the tray popup
  capabilities.json   what the artifact has to declare
install.ps1           the claudetop installer
```

Keep both programs to C# 5: the compiler that ships with Windows goes no further. When you change one, raise its version so that installed copies update:

- `Version` in `tray.cs.txt` must equal `KEEP` in `index.html`
- `Version` in `top.cs.txt` must equal `CLI` in `index.html`

Every sentence in the page and the two programs is written in both languages, side by side: `say("中文", "English")` in `index.html` and `Say("中文", "English")` in the C# files. Fixed text in the page has its English in `data-en`.

## License

The code and the owl are under the [MIT License](LICENSE). The dotted-orb animation and the typeface come from other projects: see [THIRD_PARTY.md](THIRD_PARTY.md).
