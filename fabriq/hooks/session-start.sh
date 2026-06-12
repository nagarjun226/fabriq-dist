#!/usr/bin/env bash
# Print a one-line fabriq status as Claude Code session-start context.
# The hook output appears in the session transcript before the user's first
# turn, so the agent knows whether fabriq is set up.

set -u

# If the CLI isn't on PATH, silently no-op — don't break the session.
if ! command -v fabriq >/dev/null 2>&1; then
  exit 0
fi

# whoami prints one of:
#   server: <url>\nnot paired
#   server: <url>\nmachine: <name> (<id>)\ncurrent workspace: <none>
#   server: <url>\nmachine: ...\nworkspace: <name> (<id>)\nagent: <name> (<id>)
out=$(fabriq whoami 2>/dev/null || true)
case "$out" in
  *"not paired"*)
    echo "fabriq: not paired — run /fabriq:pair <code> when ready"
    ;;
  *)
    server=$(echo "$out" | awk -F': ' '/^server:/ {print $2}')
    agent=$(echo "$out"  | awk -F': ' '/^agent:/  {print $2}')
    if [ -n "$agent" ]; then
      echo "fabriq: paired as $agent on $server"
    elif echo "$out" | grep -q '^machine:'; then
      # Paired but no active workspace — the machine still needs an agent
      # registered in the web app, then `fabriq use <workspace>`.
      echo "fabriq: paired, no active workspace — register an agent in the web app, then /fabriq:use <workspace>"
    fi
    ;;
esac
