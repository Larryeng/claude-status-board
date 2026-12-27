# Ask Claude to create your status board

[繁體中文](publish-prompt.md)

Start a new chat with Claude and paste all of this:

```text
Take the board/ folder of the public GitHub repository https://github.com/Larryeng/claude-status-board
and make it a new artifact that only I can see, titled "Claude Status Board".

1. Get the repository first (git clone). Read the files in board/ and check that nothing is wrong before you create anything.
2. index.html is the home page. Include every other file in board/ under the same name, except capabilities.json. Change nothing in any file except the <title> of index.html, which takes the title above.
3. board/capabilities.json is the full set of capabilities this artifact has to declare.
   If my account has no "Claude Code Remote" connector, leave out the mcp part and keep the rest.
4. When it is done, give me the link and remind me to open it in the Claude desktop app and press Install on the page.
5. Last, give me the reporting rule from docs/report.en.md with my link filled in, and remind me to paste it
   into my instructions for Claude.
```

Keep the title as it is: the tray icon uses it to find the board's shortcut. The board is in English unless your Claude is in Chinese, and you can switch in its settings.

## Update to a new version

In the same chat, or in a new one with your artifact's link:

```text
Update my status board <link to your artifact> with the latest board/ from https://github.com/Larryeng/claude-status-board.
Include every file in board/ except capabilities.json, new ones too. Keep the file names and capabilities as they are in the repository, and leave the database alone.
```

After an update, the Claude desktop app asks for permissions again. The companion and `claudetop` replace themselves with the new version.
