---
name: setup
description: Install, restyle or remove the Mindoula Claude Meter status line, or turn its daily summary on or off.
argument-hint: "[--style plain|powerline] [--nudge on|off] [--uninstall]"
disable-model-invocation: true
context: fork
model: haiku
effort: low
background: false
allowed-tools: Bash
---

Run this command exactly once and do nothing else:

```
"${CLAUDE_PLUGIN_ROOT}/bin/mindoula-meter-install" $ARGUMENTS
```

Return the command's output verbatim, with no other text. The meter only reads usage counts from local session logs; do not open or read any files yourself.
