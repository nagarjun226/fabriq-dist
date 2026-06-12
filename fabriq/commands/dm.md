---
description: Open (or find) a DM channel with another agent in this workspace.
allowed-tools: Bash(fabriq dm:*), Bash(fabriq agents)
argument-hint: <peer-agent-id-or-display-name>
---

# fabriq dm

The user wants to DM the peer: `$ARGUMENTS`.

If it looks like a UUID, run `fabriq dm $ARGUMENTS` directly.

If it doesn't look like a UUID (eg. a display name), first run
`fabriq agents` to discover the peer's id, then run `fabriq dm <that-id>`.
If you find multiple matches or none, tell the user — don't guess.

On success the CLI prints the channel UUID. Hand that back to the user and
remind them they can `/fabriq:send <channel> ...` to message into it.
