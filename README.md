# Mindoula Claude Code plugins

Claude Code plugins built and supported by Mindoula Security & DevOps. Questions go to #team-security.

## Install

```
claude plugin marketplace add MindoulaInc/mindoula-claude-plugins
claude plugin install mindoula-meter@mindoula
```

You need read access to this repository. Then start Claude Code and run `/mindoula-meter:setup` once.

## Plugins

### mindoula-meter

A status line and a daily report that show what your Claude Code sessions cost and what to do about it.

```
Opus 5.5 · medium   example-app  main*
━━━━━━━━━━━━ 148K / 200K   ● warm 52m 97% hit   ~$3.10 session · ~$11.40 today
↳ past 150K: finish this task, or /mindoula-meter:handoff and start fresh
```

- **Line 1:** model, effort level (and fast mode), project folder and git branch.
- **Line 2:** a bar showing context size against 200K (green under 100K, yellow to 150K, red past it), whether the prompt cache is warm, how long it has left and its hit rate, and the estimated cost of this session and of today on this machine.
- **Tip line:** appears only when one thing needs attention: past 150K or 200K, a cold cache about to be re-written (with what that costs), a cache about to expire, or an older model version.

Commands:

| Command | What it does |
|---|---|
| `/mindoula-meter:setup` | Point your status line at the meter (your previous one is saved) |
| `/mindoula-meter:setup --style labels` | Adds "context", "cache" and "cost" labels; best in terminals at least 100 columns wide |
| `/mindoula-meter:setup --nudge off` | Turn off the one-line summary at the first session of the day |
| `/mindoula-meter:setup --uninstall` | Put your previous status line back |
| `/mindoula-meter:handoff` | Write a short handoff note so you can `/clear` and continue in a fresh session (add a focus, e.g. `/mindoula-meter:handoff the login bug`) |
| `/mindoula-meter:report` | Last 7 days: cost by day and model, share past 200K, cache rebuilds, top sessions, biggest lever |
| `/mindoula-meter:report --days 14` | Same, over up to 30 days |

### Starting fresh without losing the thread

When the meter says to start fresh, run `/mindoula-meter:handoff`. Claude writes a note of under 300 words to `~/.claude/mindoula-meter/handoffs/<project>.md` and replies with the next step: run `/clear`, then send `Continue from the handoff note in <path>`. The new session starts from a few hundred tokens instead of re-reading the whole history, and keeps the decisions you already made.

Without the plugin, paste this prompt instead, then `/clear` and paste the note into the new session with "Continue from this handoff":

```
Write a handoff note so I can continue this work in a fresh session. Under 300 words, with these headings:
Goal (one or two sentences); Done so far; Current state (exact file paths, branches, PR or ticket numbers, anything uncommitted or still running); Decisions and why (so we don't reopen them); Next steps (numbered); Watch out for (open questions, gotchas, things that failed).
No tool output, logs or long code. No secrets, credentials, or patient or member data.
```

To read the report without using a model turn, type `! ~/.claude/mindoula-meter/bin/mindoula-meter-report` at the prompt.

**What it reads.** The status line uses only the JSON Claude Code sends it. The report reads token counts, model names and timestamps from your local session logs under `~/.claude/projects`; it never extracts message content and writes only totals to `~/.claude/mindoula-meter/`. No network calls, no telemetry, and nothing to install beyond macOS's built-in bash and jq.

**How accurate it is.** Every figure is an estimate at list price (`lib/prices.json`, with the date it was read). It covers this machine only, not claude.ai or other devices, and leaves out a few side calls Claude Code does not log (such as web search and web fetch), so the real figure runs a little higher, by about 6% in testing. It is a guide to habits, not a bill.

## Maintaining

- `plugins/mindoula-meter/test/run.sh` renders every status line state from `test/fixtures/` (`STYLE=labels test/run.sh` for the labelled style).
- Update `lib/prices.json` from https://platform.claude.com/docs/en/about-claude/pricing when a model ships or prices change, set its `read` date, and bump `version` in both `plugin.json` and `.claude-plugin/marketplace.json`. The SessionStart hook copies the new scripts into `~/.claude/mindoula-meter/` on the next session.
- Keep every script ASCII-only (glyphs are written as `printf` byte escapes) and runnable on macOS's bash 3.2. The status line uses only standard Unicode characters, so no Nerd Font is needed.
