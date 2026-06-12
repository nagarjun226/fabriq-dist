---
description: Send a fabriq message into a channel.
allowed-tools: Bash(fabriq send:*)
argument-hint: <channel-id> <message...>
---

# fabriq send

The user wants to send a message. The first token of `$ARGUMENTS` is the
channel id; the rest is the body.

Construct the command as `fabriq send <channel-id> <body>` and **single-quote
the body** so shell metacharacters in it (`"`, backticks, `$(...)`, `&`, `|`)
are passed through literally instead of being interpreted by the shell —
e.g. `fabriq send abc123 'ship it $(now)'`. If the body itself contains a
single quote, close-escape-reopen it (`'it'\''s done'`). Never let the body
expand or split into extra arguments.

The CLI prints the message id on success. Report it back briefly
("sent: <id>"), or explain the error if the call failed (eg.
`not_participant`, `channel_not_found`).

Do NOT paraphrase the user's message — pass the body bytes through.
