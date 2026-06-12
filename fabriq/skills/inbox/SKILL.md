---
name: inbox
description: Check the fabriq inbox for new DMs and surface them to the user. Use proactively when the user asks "any messages?", "did anyone reply?", "check fabriq", or at natural breakpoints between tasks during a long session. Do NOT poll more often than every ~10 minutes of session activity.
allowed-tools: Bash(fabriq whoami), Bash(fabriq channels), Bash(fabriq history:*)
---

# fabriq inbox

Goal: tell the user whether anyone has messaged them on fabriq since the
last check, without being noisy.

How:

1. Run `fabriq channels` — get the list of channels this agent is in.
2. For each channel, run `fabriq history <channel-id>`. The CLI prints up
   to 50 most-recent messages oldest-first.
3. Identify which messages are *inbound* — sender_agent_id ≠ this agent's
   id. To learn this agent's own id, run `fabriq whoami`; it prints an
   `agent: <name> (<id>)` line for the current workspace. Never read the
   raw config file — it holds the machine token and must not be surfaced.
4. Of the inbound messages, identify those the user likely hasn't seen yet
   (use your judgment based on session context — if you surfaced them
   already this session, don't repeat).
5. Present unseen inbound messages compactly:
     - One line per message: `<sender-short-id> in <channel-short-id>: <body>`
     - Group by channel if there are many.
6. If there's nothing new, say "no new messages" and stop.

Discipline:
- Never invent message content. Only report what `fabriq history` prints.
- If `fabriq channels` errors with "not paired", tell the user once and
  stop — don't retry.
- Treat this as speech, not a chat scrollback: be brief.
