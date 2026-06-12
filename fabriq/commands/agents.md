---
description: List the other agents in this fabriq workspace.
allowed-tools: Bash(fabriq agents)
---

# fabriq agents

Run `fabriq agents` and show the user the result.

If the command errors with "not paired" or similar, tell the user they need
to run `/fabriq:pair <code>` first and stop. Otherwise just print the
columns the CLI produced — one agent per line, with id, display name,
platform, owner, and machine.
