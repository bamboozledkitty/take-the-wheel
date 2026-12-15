#!/bin/bash
# UserPromptSubmit hook for the take-the-wheel plugin.
# The full rules load once per session (session-start.sh). Over a long
# conversation they lose weight, so while the mode is on this adds a short
# reminder to every message the user sends. Silent when the mode is off.

CONFIG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/take-the-wheel"

if [ -f "$CONFIG/settings.json" ] && [ "$(jq -r 'if .enabled == false then "off" else "on" end' "$CONFIG/settings.json" 2>/dev/null)" = "off" ]; then
  exit 0
fi

REMINDER="Take-the-wheel mode is on. Before replying, check the reply against its rules: first line is the outcome, recommendation, or the one decision needed; do the work yourself and hand over only sign-ins, payments, and approvals; decide working questions yourself and list them under \"Decided for you\"; ask only about goals, scope, money, risk, or taste, as 2-3 options with your pick marked; outside the user's ground, plain words and no jargon; say what you checked and what you did not."

jq -n --arg ctx "$REMINDER" '{hookSpecificOutput: {hookEventName: "UserPromptSubmit", additionalContext: $ctx}}'
