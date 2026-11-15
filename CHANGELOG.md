# Changelog

## 3.2.1

- Fixed: the rules skill and the command shared a name, which hid the command's argument hint and one of the two from the menu. The rules skill is now `working-rules` and no longer appears in the slash-command menu, so typing `/take-the-wheel` shows only the command.

## 3.2.0

- New `/take-the-wheel update` command: updates the plugin to the latest release and reports the old and new version.
- `/take-the-wheel status` now also shows the installed version.

## 3.1.0

- In chat apps, where the profile file on your computer cannot be read, the agent now uses the app's saved preferences or memory as your profile.

## 3.0.0

- Renamed from orchestrator-mode to take-the-wheel. The command is now `/take-the-wheel`, and your files live in `~/.claude/take-the-wheel/`.
- First public release. The rules load at the start of every session and again after every summary, tailored by your profile from `/take-the-wheel setup`.
