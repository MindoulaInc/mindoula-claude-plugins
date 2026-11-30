---
name: handoff
description: Write a short handoff note for this session so you can /clear and continue in a fresh, much cheaper session without losing the thread.
argument-hint: "[what the next session should focus on]"
disable-model-invocation: true
allowed-tools: Bash, Write
---

The user wants to start a fresh session and needs a handoff note that lets the next session pick up the work without the full history.

1. Run `"${CLAUDE_PLUGIN_ROOT}/bin/mindoula-meter-handoff-path" "$PWD"` and use the path it prints.
2. Write the note to that path with the Write tool, replacing any earlier note. Use these headings, in this order, and keep the whole note under 300 words:
   - **Goal:** the task in one or two sentences.
   - **Done so far:** what is finished, briefly.
   - **Current state:** exact file paths, branches, PR or ticket numbers, and anything still running or uncommitted.
   - **Decisions and why:** choices already made, so the next session does not reopen them.
   - **Next steps:** numbered, in order.
   - **Watch out for:** open questions, gotchas, things that failed.
   If the user gave a focus ($ARGUMENTS), center the note on it and leave out unrelated threads.
3. Do not paste tool output, logs or long code into the note (a line or two of code is fine when it matters). Never include secrets, credentials, or patient or member data.
4. Reply with only these two lines, filling in the path:

   Handoff saved to `<path>`.
   Next: run `/clear`, then send: `Continue from the handoff note in <path>`
