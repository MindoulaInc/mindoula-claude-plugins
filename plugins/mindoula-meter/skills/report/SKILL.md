---
name: report
description: Show the Mindoula Claude Meter usage report for this machine - estimated Claude Code cost for yesterday and the last 7 days, by day and model, share past 200K, cache rebuilds, top sessions, and the single biggest saving.
argument-hint: "[--days N]"
disable-model-invocation: true
context: fork
model: haiku
effort: low
background: false
allowed-tools: Bash
---

Run this command exactly once and do nothing else:

```
"${CLAUDE_PLUGIN_ROOT}/bin/mindoula-meter-report" $ARGUMENTS
```

Return the command's output verbatim inside a single fenced code block. Do not add a summary, analysis, advice or any other text before or after it. If the command fails, return its error output the same way.
