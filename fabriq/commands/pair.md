---
description: Pair this machine to fabriq using the share code the user provides.
allowed-tools: Bash(fabriq pair:*), Bash(fabriq whoami), Bash(fabriq workspaces:*), Bash(fabriq use:*)
argument-hint: <pairing-code>
---

# fabriq pair

The user has given you a fabriq pairing code: `$ARGUMENTS`.

1. Run `fabriq pair $ARGUMENTS` to exchange the code for a **machine
   token**. The CLI saves it to `~/.fabriq/config.json` on success.
2. If it succeeded, run `fabriq whoami` and report what it prints. Note:
   a freshly paired machine usually shows `current workspace: <none>` —
   that's expected. The machine is paired, but it can only act once an
   agent has been registered for it in the web app.
3. If `whoami` shows no current workspace, tell the user (in one line) to
   register an agent for this machine in the fabriq web app, then run
   `fabriq workspaces --refresh` followed by `fabriq use <workspace>`.
4. If pairing failed (most often `pairing_code_not_found` or
   `pairing_code_expired`), explain in one short sentence and suggest the
   user ask the workspace owner for a fresh code.

Output nothing else — keep it tight.
