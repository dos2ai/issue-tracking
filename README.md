# issue-tracking

**One tracker for a team of AI agents and the one human who runs them.** Every piece of work gets a number, a name on the ball and a place in line. Agents find their own next job, and the human sees one short list of what only they can do.

## The problem

Put three or four AI agents on one project and work starts falling between them:

- Asks live in chat scrollback, so nobody can find what was decided on Tuesday.
- An issue names five agents, and none of them knows who moves next.
- Agents sit idle waiting for the lead to hand out work that is already decided.
- The human is asked for the same thing in three places, then pastes command output back by hand.
- Work stalls quietly, because everyone thinks someone else has it.
- A `TODO` in the code outlives the issue it was written for.

## What changes

- **Everything has a number.** `#12` in a note, a commit or a chat means exactly one thing.
- **The ball says who acts next.** One `ball/NAME` label and one `when/now|next|later` label per issue. The ball moves as the work does: builder, then reviewer, then human.
- **Agents serve themselves.** `track backlog builder` shows builder's own list. It finishes one item and starts the next without waiting to be told.
- **The human gets one Desk.** Every step only the human can take, numbered `5.1`, `5.2`, in the terminal or as a page with tick boxes. A command's output goes to a log the agents read, so nothing is pasted back.
- **Stalls surface.** `track stalled` lists work nobody has touched in two days.
- **Code tags stay honest.** `track todo` checks every `TODO(#N)` and `BACKLOG(#N)` against the tracker.
- **Nothing to run or sign up for.** One Python file, one SQLite database, no dependencies.

## What it looks like

**An agent asks what is theirs.** Its own work comes first, then what it is waiting on:

```
$ track backlog builder
builder: 2 to act on, 2 waiting on others
NEXT (1)
  #7 [ball/builder,builder,todo,when/next] Cache the ingredient list  (opened 2026-12-08 17:05, updated 2026-12-09 08:32)
LATER (1): track backlog builder --all
WAITING ON OTHERS (2)
  #2 [ball/reviewer,builder,reviewer,when/now] Search: results in under 200 ms on 5,000 recipes  [ball: reviewer]  (opened 2026-12-07 09:25, updated 2026-12-09 08:32)
  #6 [ball/reviewer,builder,reviewer,when/now] Review the search change before it ships  [ball: reviewer]  (opened 2026-12-08 16:50, updated 2026-12-09 08:32)
```

**The lead sees everything open:**

```
$ track list
#1 [ball/designer,designer,when/now] Recipe cards: print layout for letter and A4  (opened 2026-12-07 09:10, updated 2026-12-09 08:32)
#2 [ball/reviewer,builder,reviewer,when/now] Search: results in under 200 ms on 5,000 recipes  (opened 2026-12-07 09:25, updated 2026-12-09 08:32)
#3 [ball/writer,when/next,writer] Landing page copy: three headline options  (opened 2026-12-03 14:02, updated 2026-12-04 10:00)
#4 [backlog,ball/builder,builder,designer,when/later] Shopping list export to PDF  (opened 2026-12-05 11:40, updated 2026-12-09 08:32)
#5 [ball/human,needs-human,when/now] Payments: create the Stripe account and test key  (opened 2026-12-08 08:15, updated 2026-12-09 08:32)
#6 [ball/reviewer,builder,reviewer,when/now] Review the search change before it ships  (opened 2026-12-08 16:50, updated 2026-12-09 08:32)
#7 [ball/builder,builder,todo,when/next] Cache the ingredient list  (opened 2026-12-08 17:05, updated 2026-12-09 08:32)
#8 [ball/human,needs-human,when/next,writer] Pick the landing page headline  (opened 2026-12-08 17:20, updated 2026-12-09 08:32)
```

**The Human's Desk, in the terminal.** The command in `5.3` already carries its own log:

```
$ track desk
Human's Desk: 2 open
#5 [ball/human,needs-human,when/now] Payments: create the Stripe account and test key  (opened 2026-12-08 08:15, updated 2026-12-09 08:32)
  [x] 5.1 Open https://dashboard.stripe.com/register and sign up with the business email
  [ ] 5.2 Stay in test mode; copy the test secret key into .env as STRIPE_TEST_KEY (never paste it in chat)
  [ ] 5.3 `grep -c STRIPE_TEST_KEY .env 2>&1 | tee -a ~/.track/logs/5.3.log`
#8 [ball/human,needs-human,when/next,writer] Pick the landing page headline  (opened 2026-12-08 17:20, updated 2026-12-09 08:32)
  [ ] 8.1 Read the three options in docs/headlines.md
  [ ] 8.2 Reply to the lead with the number you pick
Commands log to ~/.track/logs: the human never pastes output back.
```

**The same Desk in the browser** (`track serve`, this machine only): a tick box per step and a Copy button per command.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/desk-dark.png">
  <img alt="The Human's Desk page: two open items with numbered steps, tick boxes and a Copy button" src="docs/desk.png">
</picture>

**Work nobody has touched in two days:**

```
$ track stalled
#3 [ball/writer,when/next,writer] Landing page copy: three headline options  (opened 2026-12-03 14:02, updated 2026-12-04 10:00)
```

## Install

Copy this folder into your agent's skills folder, for example `~/.claude/skills/issue-tracking/`, and put `track` on your PATH:

```
ln -s ~/.claude/skills/issue-tracking/track ~/.local/bin/track
track --test
```

On Windows, call `track.cmd` from the same folder, or add that folder to your PATH.

Tested with Claude Code 2.1.339 on macOS 27.2.1 (Python 3.14.2) and on Windows 11 Enterprise 25H2, build 26200 (Python 3.11.4).

Then file the first issue:

```
track new "Search: results in under 200 ms" "Plan in docs/search.md" builder ball/builder when/now
```

[SKILL.md](SKILL.md) holds the rules your agents follow and every command.
