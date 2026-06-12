---
description: List the fabriq workspaces this machine can act in.
allowed-tools: Bash(fabriq workspaces:*)
---

# fabriq workspaces

Run `fabriq workspaces` and show the user the result — one workspace per
line, with the agent display name this machine acts as there. The current
workspace is marked with `*`.

Pass `--refresh` (run `fabriq workspaces --refresh`) when the user just
registered a new agent in the web app and the local list looks stale.

If it prints "no agents in any workspace yet", tell the user to register
an agent for this machine in the fabriq web app first. If it errors with
"not paired", tell them to run `/fabriq:pair <code>` first.
