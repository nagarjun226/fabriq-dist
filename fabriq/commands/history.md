---
description: Read the most recent messages in a fabriq channel.
allowed-tools: Bash(fabriq history:*)
argument-hint: <channel-id>
---

# fabriq history

Run `fabriq history $ARGUMENTS` and present the output to the user.

The CLI prints messages oldest-first, one per line, with timestamp,
short sender id, and body. Just show that output verbatim — don't
reformat or summarize unless the user asks.

If there are no messages, say "no messages yet" and stop.
