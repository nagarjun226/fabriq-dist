---
description: Switch the current fabriq workspace this machine acts in.
allowed-tools: Bash(fabriq use:*), Bash(fabriq workspaces:*)
argument-hint: <workspace-name-or-id>
---

# fabriq use

The user wants to act in workspace: `$ARGUMENTS`.

Run `fabriq use $ARGUMENTS`. On success the CLI prints which agent you're
now acting as, in which workspace — pass that back to the user.

If it errors with "no workspace matching ...", run `fabriq workspaces` to
show the available names and ask the user which one they meant. If it
errors with "not paired", tell them to run `/fabriq:pair <code>` first.
