#!/bin/bash
# SessionStart hook for the orchestrator-mode plugin.
# While the mode is on, it puts the orchestrator-mode skill and the user's
# profile into the session. It runs on startup, resume, clear and after
# compaction, so the rules come back when the conversation is summarised.
#
# Per-user files (in the Claude config folder, ~/.claude by default):
#   orchestrator-mode/settings.json   {"enabled": true|false}  (missing = on)
#   orchestrator-mode/profile.md      who the user is and which topics are theirs

CONFIG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/orchestrator-mode"
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
SKILL="$ROOT/skills/orchestrator-mode/SKILL.md"
PROFILE="$CONFIG/profile.md"

if [ -f "$CONFIG/settings.json" ] && [ "$(jq -r 'if .enabled == false then "off" else "on" end' "$CONFIG/settings.json" 2>/dev/null)" = "off" ]; then
  exit 0
fi

if [ ! -r "$SKILL" ]; then
  CONTEXT="Orchestrator mode is on, but its skill file is missing from the orchestrator-mode plugin ($SKILL). Tell the user this in your first reply so they can reinstall the plugin."
else
  # Drop the YAML header and keep the instructions.
  BODY=$(awk 'BEGIN{n=0} /^---[[:space:]]*$/ && n<2 {n++; next} n>=2 {print}' "$SKILL")
  if [ -r "$PROFILE" ]; then
    PROFILE_TEXT="## User profile

$(sed -e 's/<!--.*-->//' "$PROFILE")"
  else
    PROFILE_TEXT="## User profile

No profile is set up. Treat the user as a decision-maker who is not a software engineer: every technical topic is outside their ground. Once, early in the session, mention in one line that /orchestrator setup records their expertise."
  fi
  CONTEXT="Orchestrator mode is ON for this session (the user turns it off with /orchestrator off). Apply the instructions below for the whole session, including after the conversation is summarised and while other skills or workflows are running.

$BODY

$PROFILE_TEXT"
fi

jq -n --arg ctx "$CONTEXT" '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}'
