---
description: Switch take-the-wheel mode on or off, set up your profile, update the plugin, or show its status
argument-hint: "[on | off | setup | update | status]"
---

Take-the-wheel mode keeps two files in the folder `take-the-wheel` inside the Claude config folder (`$CLAUDE_CONFIG_DIR`, or `~/.claude` when that is unset):

- `settings.json` holds `{"enabled": true}` or `{"enabled": false}`. A missing file counts as on.
- `profile.md` says who the user is and which topics are their ground. The plugin's template is at `${CLAUDE_PLUGIN_ROOT}/templates/profile.md`.

The plugin's SessionStart hook reads both and loads the take-the-wheel skill and the profile into every session while the mode is on.

The argument is: `$ARGUMENTS`

- `on`: write `{"enabled": true}` to `settings.json`, creating the folder if needed. Then load the `take-the-wheel` skill and apply it for the rest of this session. Confirm in one line.
- `off`: write `{"enabled": false}` to `settings.json`. Stop applying the take-the-wheel instructions for the rest of this session, even though they are already in the conversation. Confirm in one line that it is off and that new sessions will start without it.
- `setup`: interview the user to fill in the profile, one question at a time, each with a suggested answer: their role, the fields where they are the expert, the fields where they want plain language, and any other standing preferences. If `profile.md` already exists, show it first and ask only what they want to change. Write the result to `profile.md` in the template's shape, without the template's comments, then show it and say it applies from the next session.
- `update`: bring the plugin up to date. Note the installed version from `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`, then run `claude plugin marketplace update take-the-wheel` followed by `claude plugin update take-the-wheel@take-the-wheel`. Report in one or two lines the old and new version, or that it was already up to date, and that the new version applies from the next session. If the `claude` command is not available, as in a chat app, say that this app updates the plugin on its own from its source.
- `status` or no argument: say in one or two lines whether the mode is on or off, whether a profile is set up, and the installed version from `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`.
