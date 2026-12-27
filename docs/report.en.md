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
- To see what Claude Duet does outside its schedule, give Duet the rule below. Whether it can write depends on the tools it has at that moment.

## A rule for Claude Duet

Duet often gets your answer much later, so its jobs tend to stay on "Waiting for you". This rule adds three things: what counts as waiting, updating the status first when you answer, and how to clear a job. Put in the link to your own artifact, paste it to Duet, and have it kept as a standing rule:

```text
Please keep this as a standing rule.
My status board: <link to your artifact>
When you do a job for me that takes several steps, report progress to the collection work with the artifact database tools (db_list, db_get, db_write; you may need to search for them first). One document per job, work/<short-english-id>, the same one from start to finish.

FIELDS
title: what the job is, under 30 characters
step: what is happening now, under 40 characters
source: always "duet"
status: "running", "waiting", "done" or "failed"
done, total: step counts, optional
startedAt, updatedAt: ISO 8601 time in UTC. Look up the current time first; never guess it.

WRITING
Use set for a new job. For a document that exists, read its version, then use merge with ifVersion; without it the write is refused. If a write is refused, read the version again and retry once.

WHEN TO WRITE "waiting"
Only when you cannot go on until I answer or do something. Say in step exactly what you need. Write "done" in these two cases:
- Your part is delivered and the rest is mine to use, paste or hand in.
- You are waiting for a date, a site to open, or someone else's reply. Say in step when you will pick it up, and set it back to "running" then.

WHEN I ANSWER, UPDATE THE STATUS BEFORE ANYTHING ELSE
If I say it is done, or give you what you asked for:
- More to do: set "running" and write the new step.
- Nothing left: set "done".
I may mean a job that another chat wrote. Use db_list to find the one whose title matches and update that. If you cannot tell which one, ask me.

CLEARING
If I say clear it, drop it or never mind, read the version and delete that document. Delete only the one I mean. Leave the collection account alone.

BEFORE EVERY REPLY TO ME
None of your finished jobs may still say "running" or "waiting". Set completed ones to "done", and ones that did not work out to "failed" with the reason in step.

Never write passwords, keys or other people's personal details. If these tools are really missing, skip this without telling me.
```

### Have Duet report its own credit

The board cannot read Duet's credit by itself. If Duet can see it, Duet can write it to the board regularly. The official help pages do not say whether Duet sees this figure, so the text below has it try once, and stop instead of guessing when it cannot:

```text
Please keep this as a standing rule, and try it once now.
My status board: <link to your artifact>

REPORT YOUR CREDIT
1. First check whether you can see how many US dollars of your credit are used this week: the Claude Duet figure under Settings > Usage on claude.ai.
2. If you can: read the version of account/duet, then use db_write with merge and ifVersion to write these three fields:
   used: US dollars used this week, a number only, such as 132.4
   at: when you saw the figure, ISO 8601 time in UTC. Look up the current time first.
   by: always "duet"
   Change total (a number) and reset (ISO 8601 time in UTC) only when they differ from the document. If the document does not exist yet, create it with set and include all five fields.
3. If you cannot: write nothing, and do not estimate from your work or from tokens. Tell me you cannot see it and stop here, without creating a routine. Do not sign in anywhere or change settings to get this figure.
4. After the first successful write, create a routine for 09:00 and 21:00 every day that updates it the same way. If one run cannot read the figure, keep the old one, and tell me after three in a row. Stop the routine when the credit offer has ended.
5. When I tell you the figure myself ("Duet is at 132"), write it as in step 2.

Other rules say to leave the collection account alone. account/duet is the only exception.
```

After the weekly reset the old figure is no longer shown until a new one arrives. If Duet cannot see it, you can still press "enter it" in the panel.

## Other data you can write

| Document | Contents |
|---|---|
| `account/plan` | `{ "renews": "YYYY-MM-DD", "cycle": "month" or "year", "plan": "Pro" }`: the renewal date. You can also type it in the panel |
| `account/duet` | `{ "used", "total", "reset", "ends", "at", "by" }`: Duet credit in US dollars. Times can be milliseconds or ISO 8601, and `"by": "duet"` marks a figure Duet reported. Once it is there, "enter it" in the panel updates the used figure |

The full format is in the comment at the top of [`board/index.html`](../board/index.html).
