# Let Claude report its work to the board

[繁體中文](report.md)

The board cannot see inside ordinary chats. You see a task's title and step only when Claude writes them to the board's database while it works.

## How

Add this to the instructions for Claude in your Claude settings, with the link to your own artifact:

```text
When a job takes several steps, report progress to my status board <link to your artifact>:
use the artifact database tool db_write, in the collection work, one document per job: work/<short-english-id>.
Write at the start, when the step changes, when you need my answer, and at the end. Fields:
title (what the job is, under 30 characters), step (what is happening now, under 40 characters), both in English,
source ("claude", "duet" or "code"), status ("running", "waiting", "done" or "failed"),
done and total (step counts, optional), startedAt and updatedAt (ISO 8601 time in UTC).
Never write passwords, keys or other people's personal details. You may need to search for this tool before you can call it. If it is really missing, skip this without telling me.
```

## Good to know

- A chat needs the artifact tools to write here. Work from chats without them does not appear.
- The board is not told when you delete a chat, so jobs without news disappear by themselves. After 30 minutes they move down; running jobs are gone after 2 hours, and jobs waiting for you after 12.
- To clear one right away, press **Clear** next to it. Recently finished work can be cleared one by one or all at once, with a few seconds to put it back. If the chat is still alive, its next report shows the job again.
- To see what Claude Duet does outside its schedule, give Duet the same instruction. Whether it can write depends on the tools it has at that moment.

## Other data you can write

| Document | Contents |
|---|---|
| `account/plan` | `{ "renews": "YYYY-MM-DD", "cycle": "month" or "year", "plan": "Pro" }`: the renewal date. You can also type it in the panel |
| `account/duet` | `{ "used", "total", "reset", "ends", "at" }`: Duet credit in US dollars, with times in milliseconds. Once it is there, "enter it" in the panel updates the used figure |

The full format is in the comment at the top of [`board/index.html`](../board/index.html).
